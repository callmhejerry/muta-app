import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_bloc/forum_event.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_bloc/forum_state.dart';
import 'package:muta_app/shared_features/forum/data/models/like_response_model.dart';
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/shared_features/forum/entity/grouped_messages.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

class ForumBloc extends Bloc<ForumEvent, ForumState> {
  final ForumRepository _repository;
  StreamSubscription<ForumMessageEntity>? _newMessagesSubscription;
  StreamSubscription<ForumMessageEntity>? _messageUpdatesSubscription;
  StreamSubscription<LikeResponseModel>? _likeMessageSubcription;

  List<ForumMessageEntity> _allMessages = [];
  late final UserEntity user;

  bool hasSubscribed = false;

  ForumBloc({required ForumRepository repository})
    : _repository = repository,
      super(ForumInitial(forumModel: null, groupedMessages: [])) {
    on<ForumInitialLoad>(_getGroupInfo);
    on<ForumLoadOlderMessages>(_onLoadOlderMessages);
    on<ForumSendMessage>(_onSendMessage);
    on<ForumToggleLike>(_onToggleLike);
    on<ForumRefresh>(_onRefresh);
    on<ForumMessageReceived>(_onMessageReceived);
    on<ForumMessageUpdated>(_onMessageUpdated);
    on<ForumResendMessage>(_onResendMessage);
    user = sl.get<IUserRepository>().user!;
  }

  Future<void> _onResendMessage(
    ForumResendMessage event,
    Emitter<ForumState> emit,
  ) async {
    if (state.forumModel == null) return;
    final message = event.message;
    message.updateMessageStatus(
      messageStatus: ForumMessageEntityStatus.sending,
    );
    try {
      final sentMessage = await _repository.sendMessage(
        content: message.content,
        groupId: state.forumModel!.id,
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

  Future<void> _getGroupInfo(
    ForumInitialLoad event,
    Emitter<ForumState> emit,
  ) async {
    try {
      emit(
        ForumLoading(
          forumModel: state.forumModel,
          groupedMessages: _groupMessagesByDate(_allMessages),
        ),
      );

      final forum = state.forumModel ?? await _repository.getForum();

      _repository.joinRoom(roomId: forum.id);
      if (!hasSubscribed) {
        _startListening(roomId: forum.id);
      }

      final lastMessage = _allMessages.isEmpty ? null : _allMessages.first;

      debugPrint("getting latest message after ${lastMessage?.content}");

      final messages = await _repository.getLatestMessages(
        afterTime: lastMessage?.createdAt.toIso8601String(),
        groupId: forum.id,
        limit: 50,
      );

      _allMessages = [...messages, ..._allMessages];
      emit(
        ForumLoaded(
          forumModel: forum,
          groupedMessages: [
            if (messages.isNotEmpty)
              GroupedMessages(
                date: messages.first.createdAt,
                messages: messages,
              ),
            ...state.groupedMessages,
          ],
        ),
      );
    } catch (e, stackTrace) {
      if (state.groupedMessages.isEmpty) {
        emit(
          ForumError(
            message: e.toString(),
            forumModel: state.forumModel,
            groupedMessages: state.groupedMessages,
          ),
        );
      }

      showErrorMessage(
        e.toString(),
        title: "Failed to get new messages",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void _startListening({required String roomId}) {
    _newMessagesSubscription = _repository
        .newMessagesStream(roomId)
        .listen((message) => add(ForumMessageReceived(message: message)));

    _messageUpdatesSubscription = _repository.messageUpdatesStream.listen(
      (message) => add(ForumMessageUpdated(message: message)),
    );
    _likeMessageSubcription = _repository.likeMessageStream.listen((data) {
      _updateLikeFromRemote(data);
    });
  }

  // Future<void> _onInitialLoad(
  //   ForumInitialLoad event,
  //   Emitter<ForumState> emit,
  // ) async {
  //   if (state is ForumLoading) return;
  //   try {
  //     if (state is! ForumLoaded) {
  //       emit(ForumLoading(forumModel: state.forumModel));
  //     }
  //     final messages = await _repository.getLatestMessages();
  //     _allMessages = messages;
  //     final groupedMessages = _groupMessagesByDate(_allMessages);
  //     emit(
  //       ForumLoaded(
  //         groupedMessages: groupedMessages,
  //         hasMoreMessages: messages.length >= 20,
  //         forumModel: state.forumModel,
  //       ),
  //     );
  //   } catch (e) {
  //     emit(
  //       ForumError(
  //         message: 'Failed to load messages: ${e.toString()}',
  //         forumModel: state.forumModel,
  //       ),
  //     );
  //   }
  // }

  Future<void> _onLoadOlderMessages(
    ForumLoadOlderMessages event,
    Emitter<ForumState> emit,
  ) async {
    if (state is! ForumLoaded || state.forumModel == null) return;

    final currentState = state as ForumLoaded;

    // return if there is no more message or if the system is already loading older messages
    if (!currentState.hasMoreMessages || currentState.isLoadingOlder) return;
    final oldestMessage = _allMessages.isNotEmpty ? _allMessages.last : null;
    if (oldestMessage == null) return;

    emit(currentState.copyWith(isLoadingOlder: true));

    try {
      final olderMessages = await _repository.getOlderMessages(
        beforeTime: oldestMessage.createdAt.toIso8601String(),
        groupId: state.forumModel!.id,
        limit: 50,
      );

      _allMessages.addAll(olderMessages);
      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(
        currentState.copyWith(
          groupedMessages: groupedMessages,
          isLoadingOlder: false,
          hasMoreMessages: olderMessages.length >= 50,
        ),
      );
    } catch (e) {
      emit(
        currentState.copyWith(
          isLoadingOlder: false,
          error: 'Failed to load older messages: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onSendMessage(
    ForumSendMessage event,
    Emitter<ForumState> emit,
  ) async {
    if (state.forumModel == null) return;

    final message = ForumMessageEntity(
      forumId: state.forumModel!.id,
      id: "",
      content: event.content,
      createdAt: DateTime.now(),
      authorId: user.id,
      authorName: user.firstName ?? user.email,
      authorImage: user.image?.imageUrl,
      reactionsCount: 0,
      messageStatus: ForumMessageEntityStatus.sending,
    );

    _allMessages.insert(0, message);

    emit(switch (state) {
      ForumLoading _ => (state as ForumLoading).copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      ForumLoaded _ => (state as ForumLoaded).copyWith(
        isSendingMessage: true,
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      ForumInitial _ => (state as ForumInitial).copyWith(
        messages: _groupMessagesByDate(_allMessages),
      ),
      ForumError _ => (state as ForumError).copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      _ => state,
    });

    try {
      final forum = state.forumModel ?? await _repository.getForum();
      final sentMessage = await _repository.sendMessage(
        content: event.content,
        groupId: forum.id,
      );

      message.updateMessageStatus(
        messageStatus: ForumMessageEntityStatus.sent,
        messageId: sentMessage,
      );

      _repository.emitSendMessage(data: message.toJson(), groupId: forum.id);

      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(switch (state) {
        ForumLoaded _ => (state as ForumLoaded).copyWith(
          groupedMessages: groupedMessages,
          isSendingMessage: false,
          forum: forum,
        ),
        ForumInitial _ => (state as ForumInitial).copyWith(
          messages: groupedMessages,
        ),
        ForumError _ => (state as ForumError).copyWith(
          groupedMessages: groupedMessages,
        ),
        _ => state,
      });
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

  Future<void> _onToggleLike(
    ForumToggleLike event,
    Emitter<ForumState> emit,
  ) async {
    if (state is! ForumLoaded) return;

    final message = event.message;

    final isCurrentlyLiked = message.isLiked;

    message.updateLikeStatus(!isCurrentlyLiked);

    try {
      await _repository.toggleLike(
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

  Future<void> _onRefresh(ForumRefresh event, Emitter<ForumState> emit) async {
    add(ForumInitialLoad());
  }

  void _onMessageReceived(
    ForumMessageReceived event,
    Emitter<ForumState> emit,
  ) {
    if (state is! ForumLoaded) return;

    _allMessages.insert(0, event.message);

    emit(switch (state) {
      ForumLoading _ => (state as ForumLoading).copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      ForumLoaded _ => (state as ForumLoaded).copyWith(
        isSendingMessage: false,
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      ForumInitial _ => (state as ForumInitial).copyWith(
        messages: _groupMessagesByDate(_allMessages),
      ),
      ForumError _ => (state as ForumError).copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
      _ => state,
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

  void _onMessageUpdated(ForumMessageUpdated event, Emitter<ForumState> emit) {
    if (state is! ForumLoaded) return;

    final messageIndex = _allMessages.indexWhere(
      (m) => m.id == event.message.id,
    );
    if (messageIndex != -1) {
      _allMessages[messageIndex] = event.message;
      final currentState = state as ForumLoaded;
      emit(
        currentState.copyWith(
          groupedMessages: _groupMessagesByDate(_allMessages),
        ),
      );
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
  Future<void> close() {
    _newMessagesSubscription?.cancel();
    _messageUpdatesSubscription?.cancel();
    _likeMessageSubcription?.cancel();
    return super.close();
  }
}
