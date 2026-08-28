import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/chats/bloc/chat_list_bloc/chat_list_bloc_state.dart';
import 'package:muta_app/shared_features/chats/domain/repository/chat_repository.dart';

class ChatListBloc extends Cubit<ChatListBlocState> {
  IChatRepository chatRepository;
  ChatListBloc({required this.chatRepository})
    : super(
        ChatListBlocState(
          chatLists: null,
          error: null,
          errorMessage: null,
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> getPrivateChats() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final chats = await chatRepository.getChatList();
      emit(
        state.copyWith(
          chatLists: chats,
          stateStatus: chats.isEmpty ? StateStatus.empty : StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: 'Opps something went wrong',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          error: e,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
