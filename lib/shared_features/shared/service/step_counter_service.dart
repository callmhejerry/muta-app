import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/utils/app_logger.dart';
import 'package:muta_app/locator.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum StepTrackingState {
  idle,
  permissionDenied,
  permissionRequestFailed,
  unavailable,
  tracking,
}

/// #34 — counts today's steps from the phone's step sensor and syncs them to
/// the API (`PUT /users/log-steps`) so they appear in the Daily Nugget slot
/// and in the coach/analysis data.
///
/// The sensor reports steps since the last reboot, so the service keeps a
/// per-day baseline in SharedPreferences: todaySteps = sensor - baseline.
class StepCounterService {
  @visibleForTesting
  StepCounterService({required this._isAndroid});

  static final StepCounterService instance = StepCounterService(
    isAndroid: Platform.isAndroid,
  );

  static const _baselineKey = 'steps_baseline';
  static const _baselineDayKey = 'steps_baseline_day';
  static const _lastTodayKey = 'steps_last_today';
  static const int dailyGoal = 8000;

  final ValueNotifier<int?> todaySteps = ValueNotifier<int?>(null);
  final ValueNotifier<StepTrackingState> state = ValueNotifier(
    StepTrackingState.idle,
  );

  final bool _isAndroid;
  Future<void>? _starting;
  StreamSubscription<StepCount>? _subscription;
  DateTime? _lastSyncAt;
  int _lastSyncedSteps = -1;

  String get _today => DateFormat('yyyy-MM-dd').format(DateTime.now());

  /// Checks activity permission and starts listening once for concurrent calls.
  Future<void> start({bool requestPermission = true}) {
    return _starting ??= _start(requestPermission: requestPermission)
        .whenComplete(() {
          _starting = null;
        });
  }

  Future<void> _start({required bool requestPermission}) async {
    if (_subscription != null) return;
    final bool granted;
    try {
      granted = await _ensurePermission(request: requestPermission);
    } catch (error, stackTrace) {
      AppLogger.e(
        'Could not check or request activity permission',
        error,
        stackTrace,
      );
      state.value = StepTrackingState.permissionRequestFailed;
      return;
    }
    if (!granted) {
      state.value = StepTrackingState.permissionDenied;
      return;
    }
    try {
      _subscription = Pedometer.stepCountStream.listen(
        _onStepCount,
        onError: (Object error) {
          AppLogger.e('Step sensor unavailable', error, null);
          state.value = StepTrackingState.unavailable;
          _subscription?.cancel();
          _subscription = null;
        },
        cancelOnError: true,
      );
      state.value = StepTrackingState.tracking;
    } catch (e, s) {
      AppLogger.e('Could not start step tracking', e, s);
      state.value = StepTrackingState.unavailable;
    }
  }

  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
    state.value = StepTrackingState.idle;
  }

  Future<bool> _ensurePermission({required bool request}) async {
    // iOS: Core Motion shows its own prompt when the stream starts
    // (NSMotionUsageDescription), and permission_handler's sensors check
    // needs extra Podfile macros, so we only gate Android here.
    if (!_isAndroid) return true;
    const permission = Permission.activityRecognition;
    var status = await permission.status;
    if (status.isGranted || status.isLimited) return true;
    if (!request || status.isPermanentlyDenied) return false;
    status = await permission.request();
    return status.isGranted || status.isLimited;
  }

  Future<void> _onStepCount(StepCount event) async {
    final prefs = await SharedPreferences.getInstance();
    final today = _today;
    final sensor = event.steps;

    var baseline = prefs.getInt(_baselineKey);
    final baselineDay = prefs.getString(_baselineDayKey);

    if (baseline == null || baselineDay != today) {
      // first reading of the day: keep steps already counted today, if any
      final alreadyToday = baselineDay == today
          ? (prefs.getInt(_lastTodayKey) ?? 0)
          : 0;
      baseline = sensor - alreadyToday;
      await prefs.setInt(_baselineKey, baseline);
      await prefs.setString(_baselineDayKey, today);
    } else if (sensor < baseline) {
      // phone rebooted: sensor restarted from 0
      final alreadyToday = prefs.getInt(_lastTodayKey) ?? 0;
      baseline = sensor - alreadyToday;
      await prefs.setInt(_baselineKey, baseline);
    }

    final steps = (sensor - baseline).clamp(0, 200000);
    todaySteps.value = steps;
    await prefs.setInt(_lastTodayKey, steps);
    _maybeSync(steps);
  }

  /// Sync at most every 10 minutes, or after 300 new steps.
  void _maybeSync(int steps) {
    final now = DateTime.now();
    final dueByTime =
        _lastSyncAt == null || now.difference(_lastSyncAt!).inMinutes >= 10;
    final dueBySteps = steps - _lastSyncedSteps >= 300;
    if (!dueByTime && !dueBySteps) return;
    _lastSyncAt = now;
    _lastSyncedSteps = steps;
    syncNow(steps);
  }

  Future<void> syncNow([int? steps]) async {
    final value = steps ?? todaySteps.value;
    if (value == null) return;
    try {
      await sl<AppClient>().put(
        path: '/users/log-steps',
        data: {'steps': value, 'date': _today, 'goal': dailyGoal},
      );
    } catch (e) {
      // offline etc. — the next reading retries
      _lastSyncAt = null;
    }
  }
}
