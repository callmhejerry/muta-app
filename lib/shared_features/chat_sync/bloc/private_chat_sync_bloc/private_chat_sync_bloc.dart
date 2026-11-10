import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_state.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/shared_features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

class PrivateChatSyncBloc
    extends Bloc<PrivateChatSyncBlocEvent, PrivateChatSyncBlocState> {
  final IChatRepository chatRepository;
  final WebSocketClient webSocketClient;

  List<StreamSubscription<ChatMessageEntity>> messageSubscription = [];

  PrivateChatSyncBloc({
    required this.chatRepository,
    required this.webSocketClient,
  }) : super(
         PrivateChatSyncBlocState(
           privateChats: {},
           privateChatSyncStatus: StateStatus.initial,
           error: null,
           errorMessage: null,
         ),
       ) {
    on<PrivateChatSyncBlocEventSyncPrivateChat>(_syncPrivateChat);
    on<PrivateChatSyncBlocEventSyncPrivateChatMessages>(
      _getMessagesInPrivateChat,
    );
    on<PrivateChatSyncBlocEventMarkMessagesAsRead>(_markMessageAsRead);
    on<PrivateChatSyncBlocEventHandleIncomingMessage>(_handleIncomingMessage);
    on<PrivateChatSyncBlocEventSendChatMessage>(_sendMessage);
    on<PrivateChatSyncBlocEventResendChatMessage>(_resendMessage);

    webSocketClient.websocketConnectionStateStream.listen((state) {
      if (state == WebsocketConnectionState.connected && !isClosed) {
        add(PrivateChatSyncBlocEventSyncPrivateChat());
      }
    });
  }

  // resend private message
  Future<void> _resendMessage(
    PrivateChatSyncBlocEventResendChatMessage event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) async {
    final chatMessage = event.messageEntity;
    final privateChat = state.privateChats[chatMessage.chatId];
    if (privateChat == null) return;

    try {
      final messageId = await chatRepository.sendMessage(
        message: chatMessage,
        roomId: chatMessage.chatId,
        receiverId: privateChat.receiver.id,
      );

      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.sent,
        messageId: messageId,
      );
    } catch (e) {
      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.failed,
      );
    }
  }

  /// sends message to the private by the current user
  Future<void> _sendMessage(
    PrivateChatSyncBlocEventSendChatMessage event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) async {
    final currentUser = sl.get<IUserRepository>().user;
    if (currentUser == null) return;

    final privateChat = state.privateChats[event.chatId];

    final chatMessage = ChatMessageEntity(
      createdAt: DateTime.now(),
      chatId: event.chatId,
      id: UniqueKey().toString(),
      message: event.message,
      senderId: currentUser.id,
      messageStatus: ChatMessageStatus.sending,
      readBy: [currentUser.id],
    );

    privateChat?.insert(index: 0, message: chatMessage);

    try {
      final messageId = await chatRepository.sendMessage(
        message: chatMessage,
        roomId: event.chatId,
        receiverId: event.receiverId,
      );

      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.sent,
        messageId: messageId,
      );
    } catch (e) {
      chatMessage.updateChatMessageStatus(
        messageStatus: ChatMessageStatus.failed,
      );
    }
  }

  /// Handles all incoming messages in the private chats
  void _handleIncomingMessage(
    PrivateChatSyncBlocEventHandleIncomingMessage event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) {
    final privateChat = state.privateChats[event.message.chatId];
    privateChat?.insert(index: 0, message: event.message);
    privateChat?.updateUnreadMessageCount(
      privateChat.unreadMessageCount ?? 0 + 1,
    );
  }

  Future<void> _syncPrivateChat(
    PrivateChatSyncBlocEventSyncPrivateChat event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) async {
    if (state.privateChatSyncStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(privateChatSyncStatus: StateStatus.loading));

      final privateChats = await chatRepository.getChatList();

      // final allChats = <String, ChatListTileEntity>{};
      final allChats = Map<String, ChatListTileEntity>.from(state.privateChats);

      for (var chat in privateChats) {
        if (!allChats.containsKey(chat.chatId)) {
          allChats[chat.chatId] = chat;
          emit(state.copyWith(privateChats: allChats));
        }
        add(PrivateChatSyncBlocEventSyncPrivateChatMessages(privateChat: chat));
        final messageSub = chatRepository
            .incomingMessageStream(roomId: chat.chatId)
            .listen((message) {
              add(
                PrivateChatSyncBlocEventHandleIncomingMessage(message: message),
              );
            });

        messageSubscription.add(messageSub);
      }
      emit(state.copyWith(privateChatSyncStatus: StateStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          privateChatSyncStatus: StateStatus.error,
        ),
      );
    }
  }

  Future<void> _getMessagesInPrivateChat(
    PrivateChatSyncBlocEventSyncPrivateChatMessages event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) async {
    if (event.privateChat.stateStatus == StateStatus.loading) return;
    try {
      event.privateChat.changeStateStatus(StateStatus.loading);
      final futures = await Future.wait([
        chatRepository.getLatestMessages(
          chatId: event.privateChat.chatId,
          afterTime: null,
        ),
        chatRepository.getUnreadMessage(chatId: event.privateChat.chatId),
      ], eagerError: true);

      final messages = futures[0];
      final unreadMessage = futures[1].length;

      event.privateChat.changeStateStatus(StateStatus.success);
      event.privateChat.updateChatMessages(messages);
      event.privateChat.updateUnreadMessageCount(unreadMessage);
    } catch (e) {
      event.privateChat.setError(errorMessage: e.toString(), e: e);
    }
  }

  void _markMessageAsRead(
    PrivateChatSyncBlocEventMarkMessagesAsRead event,
    Emitter<PrivateChatSyncBlocState> emit,
  ) {
    final chat = state.privateChats[event.chatId];
    chat?.updateUnreadMessageCount(0);
    webSocketClient.emit("markAsRead", {"roomId": event.chatId});
  }

  @override
  Future<void> close() {
    for (var sub in messageSubscription) {
      sub.cancel();
    }
    return super.close();
  }
}
