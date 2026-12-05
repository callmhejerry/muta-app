import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/shared/service/step_counter_service.dart';
import 'package:permission_handler/permission_handler.dart';

/// #34 — live step count in the Daily Nuggets slot of the home screen.
/// Counted on the device by [StepCounterService] and synced to the API.
class StepsCard extends StatefulWidget {
  const StepsCard({super.key, this.service});

  final StepCounterService? service;

  @override
  State<StepsCard> createState() => _StepsCardState();
}

class _StepsCardState extends State<StepsCard> {
  late final service = widget.service ?? StepCounterService.instance;

  @override
  void initState() {
    super.initState();
    service.start();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<StepTrackingState>(
      valueListenable: service.state,
      builder: (context, trackingState, _) {
        if (trackingState == StepTrackingState.unavailable) {
          // phone has no step sensor: keep the slot for the daily nugget only
          return const SizedBox.shrink();
        }
        final requestFailed =
            trackingState == StepTrackingState.permissionRequestFailed;
        if (trackingState == StepTrackingState.permissionDenied ||
            requestFailed) {
          return _Container(
            child: Row(
              children: [
                const Icon(Icons.directions_walk, color: Colors.white),
                const Gap(12),
                Expanded(
                  child: Text(
                    requestFailed
                        ? 'Step tracking couldn’t start.'
                        : 'Allow physical activity access to count your steps.',
                    style: AppText.smallText.copyWith(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (requestFailed) {
                      await service.start();
                    } else {
                      await openAppSettings();
                      await service.start(requestPermission: false);
                    }
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  child: Text(requestFailed ? 'Retry' : 'Enable'),
                ),
              ],
            ),
          );
        }
        return ValueListenableBuilder<int?>(
          valueListenable: service.todaySteps,
          builder: (context, steps, _) {
            if (steps == null) return const SizedBox.shrink();
            const goal = StepCounterService.dailyGoal;
            final progress = (steps / goal).clamp(0.0, 1.0);
            final reached = steps >= goal;
            final f = NumberFormat('#,###');
            return _Container(
              child: Row(
                children: [
                  SizedBox.square(
                    dimension: 52,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 5,
                          color: Colors.white,
                          backgroundColor: Colors.white24,
                        ),
                        const Icon(Icons.directions_walk, color: Colors.white),
                      ],
                    ),
                  ),
                  const Gap(14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${f.format(steps)} steps today',
                          style: AppText.bodyLarge.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          reached
                              ? 'Daily goal reached — great work!'
                              : '${f.format(goal - steps)} to go to reach ${f.format(goal)}',
                          style: AppText.tinyText.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Container extends StatelessWidget {
  final Widget child;
  const _Container({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
