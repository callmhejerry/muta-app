import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';

class ChatBlocState {
  final List<ChatMessageEntity> messages;

  final String chatId;
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;

  ChatBlocState({
    required this.chatId,
    required this.messages,
    required this.error,
    required this.errorMessage,
    required this.stateStatus,
  });

  ChatBlocState copyWith({
    List<ChatMessageEntity>? messages,

    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return ChatBlocState(
      chatId: chatId,
      messages: messages ?? this.messages,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
