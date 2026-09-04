import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';

import '../../entities/weight_point_entity.dart';
import 'weight_trend_bloc_event.dart';
import 'weight_trend_bloc_state.dart';

class WeightTrendBloc extends Bloc<WeightTrendBlocEvent, WeightTrendBlocState> {
  final IAnalysisrepository analysisRepository;

  WeightTrendBloc({required this.analysisRepository})
    : super(WeightTrendBlocState()) {
    on<FetchWeightTrendEvent>(_fetchWeightTrend);
    on<ChangeWeightRangeEvent>(_changeWeightRange);
  }

  Future<void> _fetchWeightTrend(
    FetchWeightTrendEvent event,
    Emitter<WeightTrendBlocState> emit,
  ) async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(
        state.copyWith(
          stateStatus: StateStatus.loading,
          selectedRange: event.range,
        ),
      );
      final response = await analysisRepository.getWeightTrend(
        range: event.range,
        userId: event.userId,
      );

      DateTime? first = response.dataPoints.firstOrNull?.date;
      DateTime? last = response.dataPoints.lastOrNull?.date;
      Duration? duration = response.dataPoints.isEmpty
          ? null
          : last!.difference(first!);

      final weightPoints = response.dataPoints.isEmpty
          ? <WeightPointEntity>[]
          : response.dataPoints.map((e) {
              return WeightPointEntity(
                day: e.date,
                weight: e.weight ?? response.currentWeight ?? 0,
                label: getXAxisLabel(date: e.date, totalDuration: duration!),
              );
            }).toList();

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          selectedRange: event.range,
          currentWeight: response.currentWeight,
          previousWeight: response.previousWeight,
          growthPercentage: response.growthPercentage,
          trendDirection: response.trendDirection,
          dataPoints: weightPoints,
        ),
      );
    } catch (e) {
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  Future<void> _changeWeightRange(
    ChangeWeightRangeEvent event,
    Emitter<WeightTrendBlocState> emit,
  ) async {
    if (state.stateStatus == .loading) return;
    final previousSelectedWeightRange = state.selectedRange;
    try {
      emit(state.copyWith(stateStatus: .loading, selectedRange: event.range));
      final response = await analysisRepository.getWeightTrend(
        range: event.range,
        userId: event.userId,
      );

      DateTime? first = response.dataPoints.firstOrNull?.date;
      DateTime? last = response.dataPoints.lastOrNull?.date;
      Duration? duration = response.dataPoints.isEmpty
          ? null
          : last!.difference(first!);

      final weightPoints = response.dataPoints.isEmpty
          ? <WeightPointEntity>[]
          : response.dataPoints.map((e) {
              return WeightPointEntity(
                day: e.date,
                weight: e.weight ?? response.currentWeight ?? 0,
                label: getXAxisLabel(date: e.date, totalDuration: duration!),
              );
            }).toList();

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          selectedRange: event.range,
          currentWeight: response.currentWeight,
          previousWeight: response.previousWeight,
          growthPercentage: response.growthPercentage,
          trendDirection: response.trendDirection,
          dataPoints: event.range == .sixMonths
              ? sanitizeDataFor6months(weightPoints)
              : weightPoints,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          selectedRange: previousSelectedWeightRange,
        ),
      );
    }
  }

  List<WeightPointEntity> sanitizeDataFor6months(List<WeightPointEntity> data) {
    Map<String, WeightPointEntity> monthlyMap = {};

    for (var entry in data) {
      // Create a key like "2025-12"
      String monthKey =
          "${entry.day.year}-${entry.day.month.toString().padLeft(2, '0')}";

      // logic: If this month doesn't exist OR the current entry is newer than what we have, save it.
      if (!monthlyMap.containsKey(monthKey) ||
          entry.day.isAfter(monthlyMap[monthKey]!.day)) {
        monthlyMap[monthKey] = entry;
      }
    }

    // 3. Convert map back to list and sort by Date
    List<WeightPointEntity> sortedList = monthlyMap.values.toList()
      ..sort((a, b) => a.day.compareTo(b.day));

    // 4. Take only the last 6 months
    if (sortedList.length > 6) {
      return sortedList.sublist(sortedList.length - 6);
    }

    return sortedList;
  }

  String getXAxisLabel({
    required DateTime date,
    required Duration totalDuration,
  }) {
    switch (state.selectedRange) {
      case WeightRange.oneWeek:
        return DateFormat('E').format(date);
      case WeightRange.oneMonth:
        return DateFormat("MMM d").format(date);
      case WeightRange.sixMonths:
      case WeightRange.oneYear:
        return DateFormat('MMMM').format(date);
      case WeightRange.all:
        if (totalDuration.inDays < 30) {
          // Less than a month: "Dec 21"
          return DateFormat('MMM d').format(date);
        } else if (totalDuration.inDays < 365) {
          // Less than a year: "Dec"
          return DateFormat('MMM').format(date);
        } else {
          // More than a year: "Dec '25"
          return DateFormat('MMM yy').format(date);
        }
    }
  }
}
