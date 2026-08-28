import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_state.dart';

sealed class WeightTrendBlocEvent {}

class FetchWeightTrendEvent extends WeightTrendBlocEvent {
  final WeightRange range;

  FetchWeightTrendEvent({required this.range});
}

class ChangeWeightRangeEvent extends WeightTrendBlocEvent {
  final WeightRange range;

  ChangeWeightRangeEvent({required this.range});
}

class RefreshWeightTrendEvent extends WeightTrendBlocEvent {}
