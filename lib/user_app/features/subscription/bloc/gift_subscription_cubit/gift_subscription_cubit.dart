import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/gift_overview_model.dart';

class GiftSubscriptionState extends Equatable {
  const GiftSubscriptionState({this.overview, this.recipient});

  final GiftOverviewModel? overview;
  final PreviousRecipient? recipient;

  @override
  List<Object?> get props => [overview, recipient];
}

class GiftSubscriptionCubit extends Cubit<GiftSubscriptionState> {
  GiftSubscriptionCubit(this._loadOverview)
    : super(const GiftSubscriptionState());

  final Future<GiftOverviewModel> Function() _loadOverview;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    try {
      final overview = await _loadOverview();
      if (isClosed || request != _request) return;
      emit(
        GiftSubscriptionState(overview: overview, recipient: state.recipient),
      );
    } catch (_) {
      // The gift form is available even when the history request fails.
    }
  }

  void selectRecipient(PreviousRecipient recipient) {
    emit(GiftSubscriptionState(overview: state.overview, recipient: recipient));
  }

  void consumeRecipient() {
    emit(GiftSubscriptionState(overview: state.overview));
  }
}
