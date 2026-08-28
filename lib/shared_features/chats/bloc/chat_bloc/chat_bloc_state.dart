import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';

class ChatBlocState {
  final ChatListTileEntity chat;
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;

  ChatBlocState({
    required this.chat,
    required this.error,
    required this.errorMessage,
    required this.stateStatus,
  });

  ChatBlocState copyWith({
    ChatListTileEntity? chat,
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return ChatBlocState(
      chat: chat ?? this.chat,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
