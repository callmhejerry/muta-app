import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/quick_insight.dart';

class QuickInsightsState extends Equatable {
  const QuickInsightsState({this.headline = '', this.insights = const []});

  final String headline;
  final List<QuickInsight> insights;

  @override
  List<Object> get props => [headline, insights];
}

class QuickInsightsCubit extends Cubit<QuickInsightsState> {
  QuickInsightsCubit(this._loadInsights) : super(const QuickInsightsState());

  final Future<(String, List<QuickInsight>)> Function() _loadInsights;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    try {
      final (headline, insights) = await _loadInsights();
      if (isClosed || request != _request) return;
      emit(
        QuickInsightsState(
          headline: headline,
          insights: List.unmodifiable(insights),
        ),
      );
    } catch (_) {
      if (isClosed || request != _request) return;
      emit(const QuickInsightsState());
    }
  }
}
