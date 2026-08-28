import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/analysis/entities/weight_point_entity.dart';

enum WeightRange { oneWeek, oneMonth, sixMonths, oneYear, all }

extension XweightRange on WeightRange {
  String toStringValue({String? additionalInfo}) {
    switch (this) {
      case .oneMonth:
        return "1M${additionalInfo != null ? " ($additionalInfo)" : ""}";
      case .oneWeek:
        return "1W${additionalInfo != null ? " ($additionalInfo)" : ""}";
      case .sixMonths:
        return "6M${additionalInfo != null ? " ($additionalInfo)" : ""}";
      case .oneYear:
        return "1Y${additionalInfo != null ? " ($additionalInfo)" : ""}";
      case .all:
        return "ALL${additionalInfo != null ? " ($additionalInfo)" : ""}";
    }
  }
}

class WeightTrendBlocState {
  final StateStatus stateStatus;
  final WeightRange selectedRange;
  final double? currentWeight;
  final double? previousWeight;
  final double? growthPercentage;
  final String? trendDirection;
  final List<WeightPointEntity>? dataPoints;

  WeightTrendBlocState({
    this.stateStatus = StateStatus.initial,
    this.selectedRange = WeightRange.oneMonth,
    this.currentWeight,
    this.previousWeight,
    this.growthPercentage,
    this.trendDirection,
    this.dataPoints,
  });

  WeightTrendBlocState copyWith({
    StateStatus? stateStatus,
    WeightRange? selectedRange,
    double? currentWeight,
    double? previousWeight,
    double? growthPercentage,
    String? trendDirection,
    List<WeightPointEntity>? dataPoints,
  }) {
    return WeightTrendBlocState(
      stateStatus: stateStatus ?? this.stateStatus,
      selectedRange: selectedRange ?? this.selectedRange,
      currentWeight: currentWeight ?? this.currentWeight,
      previousWeight: previousWeight ?? this.previousWeight,
      growthPercentage: growthPercentage ?? this.growthPercentage,
      trendDirection: trendDirection ?? this.trendDirection,
      dataPoints: dataPoints ?? this.dataPoints,
    );
  }
}
