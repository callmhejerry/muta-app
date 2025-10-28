import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc_state.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';

class CallHistoryBloc extends Cubit<CallHistoryBlocState> {
  final ICallRepository callRepository;
  CallHistoryBloc({required this.callRepository})
    : super(CallHistoryBlocState());
}
