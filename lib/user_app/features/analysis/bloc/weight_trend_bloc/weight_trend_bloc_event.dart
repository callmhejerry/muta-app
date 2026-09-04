import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_state.dart';

sealed class WeightTrendBlocEvent {}

class FetchWeightTrendEvent extends WeightTrendBlocEvent {
  final String? userId;
  final WeightRange range;

  FetchWeightTrendEvent({required this.range, this.userId});
}

class ChangeWeightRangeEvent extends WeightTrendBlocEvent {
  final WeightRange range;
  final String? userId;

  ChangeWeightRangeEvent({required this.range, this.userId});
}

class RefreshWeightTrendEvent extends WeightTrendBlocEvent {
  final String? userId;
  RefreshWeightTrendEvent({this.userId});
}
