import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/features/chat_sync/chat_sync_bloc/chat_sync_bloc_event.dart';
import 'package:muta_app/features/chat_sync/chat_sync_bloc/chat_sync_state.dart';
import 'package:muta_app/features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatSyncBloc extends Bloc<ChatSyncBlocEvent, ChatSyncState> {
  final ForumRepository forumRepository;
  final IChatRepository chatRepository;

  final List<StreamSubscription<ForumMessageEntity>> forumStreamSub = [];
  final List<StreamSubscription> privateChatStreamSub = [];

  ChatSyncBloc({required this.forumRepository, required this.chatRepository})
    : super(
        ChatSyncState(
          privateChats: [],
          forumMessages: {},
          privateMessages: {},
          isSyncingForumChat: false,
          isSyncingPrivateChat: false,
        ),
      ) {
    on<ChatSyncBlocEventSyncForumChat>(_onSyncForumChat);
    on<ChatSyncBlocEventSyncPrivateChat>(_onSyncPrivateChat);
    on<ChatSyncBlocEventAddNewMessageToForum>(_addNewMessageToForum);
    on<ChatSyncBlocEventAddNewMessageToPrivateChat>(
      _addNewMessageToPrivateChat,
    );
    on<ChatSyncBlocEventSyncPrivateChatMessages>(
      _syncPrivateMessageForPrivateChat,
    );
  }

  /// this function adds new message to forum messages in the bloc state
  /// [state.forumMessages]
  void _addNewMessageToForum(
    ChatSyncBlocEventAddNewMessageToForum event,
    Emitter<ChatSyncState> emit,
  ) {
    if (state.forumMessages.containsKey(event.forumMessageEntity.forumId)) {
      state.forumMessages[event.forumMessageEntity.forumId]!.add(
        event.forumMessageEntity,
      );
    } else {
      state.forumMessages[event.forumMessageEntity.forumId] = [
        event.forumMessageEntity,
      ];
    }
    emit(state);
  }

  /// this function adds new message to forum messages in the bloc state
  /// [state.chatMessages]
  void _addNewMessageToPrivateChat(
    ChatSyncBlocEventAddNewMessageToPrivateChat event,
    Emitter<ChatSyncState> emit,
  ) {
    if (state.forumMessages.containsKey(event.chatMessageEntity.chatId)) {
      state.privateMessages[event.chatMessageEntity.chatId]!.add(
        event.chatMessageEntity,
      );
    } else {
      state.privateMessages[event.chatMessageEntity.chatId] = [
        event.chatMessageEntity,
      ];
    }
    emit(state);
  }

  Future<void> _syncPrivateMessageForPrivateChat(
    ChatSyncBlocEventSyncPrivateChatMessages event,
    Emitter<ChatSyncState> emit,
  ) async {
    try {
      final sharedPref = await SharedPreferences.getInstance();

      final lastPrivateChatMessage = sharedPref.getString(
        Constants.privateChatLastSavedMessageKey(event.privateChat.chatId),
      );

      final privateChatMessages = await chatRepository.getLatestMessages(
        chatId: event.privateChat.chatId,
        afterTime: lastPrivateChatMessage,
      );

      if (state.privateMessages.containsKey(event.privateChat.chatId)) {
        state.privateMessages[event.privateChat.chatId]!.addAll(
          privateChatMessages,
        );
      } else {
        state.privateMessages[event.privateChat.chatId] = [
          ...privateChatMessages,
        ];
      }

      final privateChatSub = chatRepository
          .incomingMessageStream(roomId: event.privateChat.chatId)
          .listen((data) {
            add(
              ChatSyncBlocEventAddNewMessageToPrivateChat(
                chatMessageEntity: data,
              ),
            );
          });

      privateChatStreamSub.add(privateChatSub);
    } catch (_) {}
  }

  void _onSyncPrivateChat(
    ChatSyncBlocEventSyncPrivateChat event,
    Emitter<ChatSyncState> emit,
  ) async {
    if (state.isSyncingPrivateChat) return;
    state.isSyncingPrivateChat = true;
    emit(state);

    try {
      final privateChats = await chatRepository.getChatList();
      for (var privateChat in privateChats) {
        add(ChatSyncBlocEventSyncPrivateChatMessages(privateChat: privateChat));
      }
      emit(state..privateChats = privateChats);
    } catch (_) {}
  }

  void _onSyncForumChat(
    ChatSyncBlocEventSyncForumChat event,
    Emitter<ChatSyncState> emit,
  ) async {
    if (state.isSyncingForumChat) return;
    state.isSyncingForumChat = true;
    emit(state);

    try {
      final forum = await forumRepository.getForum();

      final sharedPref = await SharedPreferences.getInstance();

      final lastSavedForumMessage = sharedPref.getString(
        Constants.forumLastSavedMessageKey(forum.id),
      );

      final forumRecentMessages = await forumRepository.getLatestMessages(
        groupId: forum.id,
        afterTime: lastSavedForumMessage,
      );

      if (state.forumMessages.containsKey(forum.id)) {
        state.forumMessages[forum.id]!.addAll(forumRecentMessages);
      } else {
        state.forumMessages[forum.id] = forumRecentMessages;
      }

      forumRepository.joinRoom(roomId: forum.id);

      final forumSub = forumRepository.messageUpdatesStream.listen((data) {
        add(ChatSyncBlocEventAddNewMessageToForum(forumMessageEntity: data));
      });
      forumStreamSub.add(forumSub);

      emit(state..isSyncingForumChat = false);
    } catch (e) {
      emit(state..isSyncingForumChat = false);
    }
  }

  @override
  Future<void> close() {
    for (var sub in forumStreamSub) {
      sub.cancel();
    }
    for (var sub in privateChatStreamSub) {
      sub.cancel();
    }
    return super.close();
  }
}
