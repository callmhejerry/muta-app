import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';

class ChatListBlocState {
  final List<ChatListTileEntity>? chatLists;
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;

  ChatListBlocState({
    required this.chatLists,
    required this.errorMessage,
    required this.error,
    required this.stateStatus,
  });

  ChatListBlocState copyWith({
    List<ChatListTileEntity>? chatLists,
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return ChatListBlocState(
      chatLists: chatLists ?? this.chatLists,
      errorMessage: errorMessage ?? this.errorMessage,
      error: error ?? this.error,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
