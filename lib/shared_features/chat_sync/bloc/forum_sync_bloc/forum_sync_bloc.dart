import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_event.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_state.dart';
import 'package:muta_app/shared_features/forum/data/models/like_response_model.dart'
    show LikeResponseModel;
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/shared_features/forum/entity/grouped_messages.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

class ForumSyncBloc extends Bloc<ForumSyncBlocEvent, ForumSyncBlocState> {
  ForumRepository forumRepository;
  WebSocketClient webSocketClient;

  late StreamSubscription reconnectSubscription;
  StreamSubscription? incomingMessageSubscription;
  StreamSubscription? likeMessageSubcription;
  StreamSubscription? removedMessageSubscription;

  List<ForumMessageEntity> _allMessages = [];

  UserEntity? user;

  ForumSyncBloc({required this.forumRepository, required this.webSocketClient})
    : super(
        ForumSyncBlocState(
          chatMessageStatus: StateStatus.initial,
          forumChatEntity: null,
          stateStatus: StateStatus.initial,
          unreadMessageCount: 0,
          groupedMessages: [],
        ),
      ) {
    on<ForumSyncBlocEvent>((event, emit) {});
    on<ForumSyncBlocEventSendMessage>(_sendMessage);
    on<ForumSyncBlocEventResendMessage>(_resendMessage);
    on<ForumSyncBlocEventSyncForumChat>(_syncForumChat);
    on<ForumSyncBlocEventFetchChatMessages>(_fetchChatMessages);
    on<ForumSyncBlocEventHandleIncomingForumMessage>(_handleIncomingMessage);
    on<ForumSyncBlocEventToggleLikeMessage>(_toggleLikeMessage);
    on<ForumSyncBlocEventOnSocketReconnect>(_onReconnection);
    on<ForumSyncBlocEventFetchOlderMessage>(_fetchOlderMessage);
    on<ForumSyncBlocEventMarkMessageAsRead>(_markMessageAsRead);
    on<ForumSyncBlocEventIsInChatView>(_isInChatView);
    on<ForumSyncBlocEventRemoveMessage>(_removeMessage);
    on<ForumSyncBlocEventDeleteOwnMessage>(_deleteOwnMessage);

    // #26/#27: messages flagged/deleted by an admin disappear immediately
    removedMessageSubscription = forumRepository.messageRemovedStream.listen(
      (messageId) => add(ForumSyncBlocEventRemoveMessage(messageId: messageId)),
    );

    reconnectSubscription = webSocketClient.websocketConnectionStateStream
        .listen((connectionState) {
          if (state.forumChatEntity == null &&
              connectionState == WebsocketConnectionState.connected) {
            add(ForumSyncBlocEventSyncForumChat());
          } else {
            if (connectionState == WebsocketConnectionState.connected) {
              add(ForumSyncBlocEventOnSocketReconnect());
            }
          }
        });
  }

  void _removeMessage(
    ForumSyncBlocEventRemoveMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) {
    _allMessages.removeWhere((m) => m.id == event.messageId);
    final groups = state.groupedMessages
        .map(
          (g) => GroupedMessages(
            date: g.date,
            messages: g.messages.where((m) => m.id != event.messageId).toList(),
            isNew: g.isNew,
          ),
        )
        .where((g) => g.messages.isNotEmpty)
        .toList();
    emit(state.copyWith(groupedMessages: groups));
  }

  Future<void> _deleteOwnMessage(
    ForumSyncBlocEventDeleteOwnMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    try {
      await forumRepository.deleteMessage(messageId: event.message.id);
      add(ForumSyncBlocEventRemoveMessage(messageId: event.message.id));
    } catch (e, s) {
      showErrorMessage(
        e.toString(),
        title: "Could not delete message",
        error: e,
        stackTrace: s,
      );
    }
  }

  void _isInChatView(
    ForumSyncBlocEventIsInChatView event,
    Emitter<ForumSyncBlocState> emit,
  ) {
    emit(state.copyWith(isInChatView: event.isInChatView));
    add(ForumSyncBlocEventMarkMessageAsRead());
  }

  void _markMessageAsRead(
    ForumSyncBlocEventMarkMessageAsRead event,
    Emitter<ForumSyncBlocState> emit,
  ) {
    if (state.forumChatEntity == null) return;
    webSocketClient.emit("markAsRead", {"roomId": state.forumChatEntity!.id});
    emit(state.copyWith(unreadMessageCount: 0));
  }

  void _fetchOlderMessage(
    ForumSyncBlocEventFetchOlderMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    if (state.forumChatEntity == null) return;

    if (!state.canFetchOlderMessage || state.isFetchingOlderMessage) return;

    final oldestMessage = _allMessages.isNotEmpty ? _allMessages.last : null;
    if (oldestMessage == null) return;

    try {
      emit(state.copyWith(isFetchingOlderMessage: true));
      final olderMessages = await forumRepository.getOlderMessages(
        beforeTime: oldestMessage.createdAt.toIso8601String(),
        groupId: state.forumChatEntity!.id,
        limit: 30,
      );

      _allMessages.addAll(olderMessages);
      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(
        state.copyWith(
          groupedMessages: groupedMessages,
          isFetchingOlderMessage: false,
          canFetchOlderMessage: olderMessages.length == 30,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isFetchingOlderMessage: false));
    }
  }

  void _onReconnection(
    ForumSyncBlocEventOnSocketReconnect event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    final unreadMessages = await _fetchUnreadMessage();
    if (unreadMessages == null) return;
    emit(
      state.copyWith(
        groupedMessages: [
          if (unreadMessages.isNotEmpty)
            GroupedMessages(
              date: unreadMessages.first.createdAt,
              messages: unreadMessages,
              isNew: true,
            ),
          ...state.groupedMessages,
        ],
        unreadMessageCount: unreadMessages.length,
      ),
    );
  }

  /// send a text message to a forum chat
  void _sendMessage(
    ForumSyncBlocEventSendMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    if (state.forumChatEntity == null) return;

    user = user ?? sl<IUserRepository>().user;

    if (user == null) {
      return;
    }

    final message = ForumMessageEntity(
      forumId: state.forumChatEntity!.id,
      id: UniqueKey().toString(),
      content: event.message,
      createdAt: DateTime.now(),
      author: user!,
      reactionsCount: 0,
      messageStatus: ForumMessageEntityStatus.sending,
    );

    _allMessages.insert(0, message);

    emit(state.copyWith(groupedMessages: _groupMessagesByDate(_allMessages)));

    try {
      final sentMessage = await forumRepository.sendMessage(
        content: event.message,
        groupId: state.forumChatEntity!.id,
      );

      message.updateMessageStatus(
        messageStatus: ForumMessageEntityStatus.sent,
        messageId: sentMessage,
      );

      forumRepository.emitSendMessage(
        data: message.toJson(),
        groupId: state.forumChatEntity!.id,
      );

      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(state.copyWith(groupedMessages: groupedMessages));
    } catch (e, stackTrace) {
      message.updateMessageStatus(
        messageStatus: ForumMessageEntityStatus.failed,
      );
      showErrorMessage(
        'Failed to send message: ${e.toString()}',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// toggle like and unlike of a message
  void _toggleLikeMessage(
    ForumSyncBlocEventToggleLikeMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    if (state.forumChatEntity == null) return;

    final message = event.message;

    final isCurrentlyLiked = message.isLiked;

    message.updateLikeStatus(!isCurrentlyLiked);

    try {
      await forumRepository.toggleLike(
        messageId: event.message.id,
        isLiking: !isCurrentlyLiked,
      );
    } catch (e, stackTrace) {
      message.updateLikeStatus(isCurrentlyLiked);
      showErrorMessage(
        e.toString(),
        title: "Failed to like message",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// resend a failed message
  void _resendMessage(
    ForumSyncBlocEventResendMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    if (state.forumChatEntity == null) return;

    final message = event.forumMessageEntity;
    message.updateMessageStatus(
      messageStatus: ForumMessageEntityStatus.sending,
    );
    try {
      final sentMessage = await forumRepository.sendMessage(
        content: message.content,
        groupId: state.forumChatEntity!.id,
      );
      message.updateMessageStatus(
        messageStatus: ForumMessageEntityStatus.sent,
        messageId: sentMessage,
      );
    } catch (e, stackTrace) {
      message.updateMessageStatus(
        messageStatus: ForumMessageEntityStatus.failed,
      );

      showErrorMessage(
        'Failed to send message: ${e.toString()}',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// sync forum message
  void _syncForumChat(
    ForumSyncBlocEventSyncForumChat event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          stateStatus: StateStatus.loading,
          chatMessageStatus: StateStatus.loading,
        ),
      );

      final forum = await forumRepository.getForum();

      final unreadMessages = await forumRepository.getUnreadMessages(
        forumChatId: forum.id,
      );

      _allMessages = [
        ...unreadMessages,
        ...[for (var message in state.groupedMessages) ...message.messages],
      ];

      forumRepository.joinRoom(roomId: forum.id);

      _startListening(roomId: forum.id);
      add(ForumSyncBlocEventFetchChatMessages(forumChatId: forum.id));

      emit(
        state.copyWith(
          forumChatEntity: forum,
          groupedMessages: [
            if (unreadMessages.isNotEmpty)
              GroupedMessages(
                date: unreadMessages.first.createdAt,
                messages: unreadMessages,
                isNew: true,
              ),
            ...state.groupedMessages,
          ],
          stateStatus: StateStatus.success,
          unreadMessageCount: unreadMessages.length,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          chatMessageStatus: StateStatus.error,
          error: e,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// fetch initial messages from a forum chat
  void _fetchChatMessages(
    ForumSyncBlocEventFetchChatMessages event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    try {
      if (state.groupedMessages.isEmpty) {
        emit(state.copyWith(chatMessageStatus: StateStatus.loading));
      }
      final lastMessage = _allMessages.isEmpty ? null : _allMessages.first;

      debugPrint("getting latest message after ${lastMessage?.content}");

      List<GroupedMessages> groupedMessages = state.groupedMessages;
      bool canFetchOlderMessage = state.canFetchOlderMessage;

      if (state.groupedMessages.isEmpty) {
        final latestMessage = await forumRepository.getLatestMessages(
          groupId: event.forumChatId,
          afterTime: null,
          limit: 30,
        );
        _allMessages = [...latestMessage];

        groupedMessages = _groupMessagesByDate(_allMessages);
      } else if (state.groupedMessages.length < 30 &&
          state.canFetchOlderMessage) {
        final oldestMessage = state.groupedMessages.last.messages.lastOrNull;
        if (oldestMessage != null) {
          final olderMessages = await forumRepository.getOlderMessages(
            beforeTime: oldestMessage.createdAt.toIso8601String(),
            groupId: event.forumChatId,
          );
          _allMessages = [..._allMessages, ...olderMessages];

          groupedMessages = [
            ...groupedMessages,
            ..._groupMessagesByDate(olderMessages),
          ];

          canFetchOlderMessage = olderMessages.length < 30;
        }
      }

      emit(
        state.copyWith(
          chatMessageStatus: StateStatus.success,
          groupedMessages: groupedMessages,
          canFetchOlderMessage: canFetchOlderMessage,
        ),
      );
    } catch (e) {
      if (state.groupedMessages.isEmpty) {
        emit(
          state.copyWith(
            chatMessageStatus: StateStatus.error,
            error: e,
            errorMessage: e.toString(),
          ),
        );
      }

      debugPrint("ERROR: ${e.toString()},\nFailed to get new messages");
    }
  }

  /// handle incoming message from web socket client
  void _handleIncomingMessage(
    ForumSyncBlocEventHandleIncomingForumMessage event,
    Emitter<ForumSyncBlocState> emit,
  ) async {
    _allMessages.insert(0, event.forumMessageEntity);
    var groupMessages = <GroupedMessages>[];
    if (state.isInChatView) {
      groupMessages = _groupMessagesByDate(_allMessages);
    } else {
      final latestGroupMessage = state.groupedMessages.firstOrNull;
      if (latestGroupMessage != null && latestGroupMessage.isNew) {
        groupMessages = List.from(state.groupedMessages);
        groupMessages[0].messages.insert(0, event.forumMessageEntity);
      } else {
        groupMessages = [
          GroupedMessages(
            date: event.forumMessageEntity.createdAt,
            messages: [event.forumMessageEntity],
            isNew: true,
          ),
          ...state.groupedMessages,
        ];
      }
    }

    emit(
      state.copyWith(
        groupedMessages: groupMessages,
        unreadMessageCount: state.isInChatView
            ? 0
            : (state.unreadMessageCount) + 1,
      ),
    );

    if (state.isInChatView) {
      add(ForumSyncBlocEventMarkMessageAsRead());
    }
  }

  /// fetch unread message when the web socket disconnect
  /// and reconnect.
  Future<List<ForumMessageEntity>?> _fetchUnreadMessage() async {
    if (state.forumChatEntity == null) return null;
    try {
      final unreadMessage = await forumRepository.getUnreadMessages(
        forumChatId: state.forumChatEntity!.id,
      );

      return unreadMessage;
    } catch (e) {
      debugPrint("ERROR: ${e.toString()}");
      return null;
    }
  }

  void _startListening({required String roomId}) {
    incomingMessageSubscription = forumRepository
        .newMessagesStream(roomId)
        .listen(
          (message) => add(
            ForumSyncBlocEventHandleIncomingForumMessage(
              forumMessageEntity: message,
            ),
          ),
        );

    likeMessageSubcription = forumRepository.likeMessageStream.listen((data) {
      _updateLikeFromRemote(data);
    });
  }

  void _updateLikeFromRemote(LikeResponseModel likeEvent) {
    final messageIndex = _allMessages.indexWhere(
      (m) => m.id == likeEvent.messageId,
    );
    if (messageIndex != -1) {
      _allMessages[messageIndex].updateLikeCount(likeEvent.likeCount);
    }
  }

  List<GroupedMessages> _groupMessagesByDate(
    List<ForumMessageEntity> messages, {
    bool isNew = false,
  }) {
    final Map<DateTime, List<ForumMessageEntity>> groupedMap = {};

    for (final message in messages) {
      final messageDate = DateTime(
        message.createdAt.year,
        message.createdAt.month,
        message.createdAt.day,
      );

      if (groupedMap.containsKey(messageDate)) {
        groupedMap[messageDate]!.add(message);
      } else {
        groupedMap[messageDate] = [message];
      }
    }

    return groupedMap.entries
        .map(
          (entry) => GroupedMessages(
            date: entry.key,
            messages: entry.value,
            isNew: isNew,
          ),
        )
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Latest dates first
  }

  @override
  Future<void> close() async {
    reconnectSubscription.cancel();
    incomingMessageSubscription?.cancel();
    likeMessageSubcription?.cancel();
    removedMessageSubscription?.cancel();
    return super.close();
  }
}
