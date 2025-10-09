import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/chats/bloc/chat_bloc_event.dart';
import 'package:muta_app/features/chats/bloc/chat_bloc_state.dart';
import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class ChatBloc extends Bloc<ChatBlocEvent, ChatBlocState> {
  final IChatRepository chatRepository;
  final String roomId;
  final String receiverId;

  late UserEntity currentUser;

  StreamSubscription? incomingMessageSubscription;

  ChatBloc({
    required this.chatRepository,
    required this.roomId,
    required this.receiverId,
    List<ChatMessageEntity> receivedMessages = const [],
  }) : super(
         ChatBlocState(
           chatId: roomId,
           messages: [],
           stateStatus: StateStatus.initial,
           error: null,
           errorMessage: null,
         ),
       ) {
    on<ChatBlocEventAddReceivedMessages>(_addReceivedMessagesToAllMessages);
    on<ChatBlocEventSendMessage>(_sendMessage);

    add(ChatBlocEventAddReceivedMessages(receivedMessages: receivedMessages));
    registerListeners();
    currentUser = sl.get<UserRepository>().user!;
  }

  void _sendMessage(
    ChatBlocEventSendMessage event,
    Emitter<ChatBlocState> emit,
  ) async {
    final chatMessage = ChatMessageEntity(
      createdAt: DateTime.now(),
      id: '',
      message: event.message,
      senderId: currentUser.id,
      messageStatus: ChatMessageStatus.sending,
    );
    final allMessage = state.messages;
    allMessage.insert(0, chatMessage);

    emit(state.copyWith(messages: allMessage));

    try {
      final messageId = await chatRepository.sendMessage(
        message: chatMessage,
        roomId: roomId,
        receiverId: receiverId,
      );

      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.sent,
        messageId: messageId,
      );
    } catch (e) {
      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.failed,
      );
      showErrorMessage(e.toString(), title: "Failed to send message");
    }
  }

  void _addReceivedMessagesToAllMessages(
    ChatBlocEventAddReceivedMessages event,
    Emitter<ChatBlocState> emit,
  ) {
    final allMessages = [...event.receivedMessages, ...state.messages];
    emit(state.copyWith(messages: allMessages));
  }

  void registerListeners() {
    incomingMessageSubscription = chatRepository
        .incomingMessageStream(roomId: roomId)
        .listen((data) {});
  }

  @override
  Future<void> close() {
    incomingMessageSubscription?.cancel();
    return super.close();
  }
}
