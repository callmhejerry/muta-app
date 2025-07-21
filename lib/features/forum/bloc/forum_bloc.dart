import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/forum/bloc/forum_event.dart';
import 'package:muta_app/features/forum/bloc/forum_state.dart';
import 'package:muta_app/features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/features/forum/entity/grouped_messages.dart';

class ForumBloc extends Bloc<ForumEvent, ForumState> {
  final ForumRepository _repository;
  StreamSubscription<ForumMessageEntity>? _newMessagesSubscription;
  StreamSubscription<ForumMessageEntity>? _messageUpdatesSubscription;
  List<ForumMessageEntity> _allMessages = [];

  ForumBloc({required ForumRepository repository})
    : _repository = repository,
      super(ForumInitial()) {
    on<ForumInitialLoad>(_onInitialLoad);
    on<ForumLoadOlderMessages>(_onLoadOlderMessages);
    on<ForumSendMessage>(_onSendMessage);
    on<ForumToggleLike>(_onToggleLike);
    on<ForumRefresh>(_onRefresh);
    on<ForumMessageReceived>(_onMessageReceived);
    on<ForumMessageUpdated>(_onMessageUpdated);

    _startListening();
  }

  void _startListening() {
    _newMessagesSubscription = _repository.newMessagesStream.listen(
      (message) => add(ForumMessageReceived(message: message)),
    );

    _messageUpdatesSubscription = _repository.messageUpdatesStream.listen(
      (message) => add(ForumMessageUpdated(message: message)),
    );
  }

  Future<void> _onInitialLoad(
    ForumInitialLoad event,
    Emitter<ForumState> emit,
  ) async {
    if (state is ForumLoading) return; // Prevent multiple loads
    try {
      if (state is! ForumLoaded) {
        emit(ForumLoading());
      }
      final messages = await _repository.getLatestMessages();
      _allMessages = messages;
      final groupedMessages = _groupMessagesByDate(_allMessages);
      emit(
        ForumLoaded(
          groupedMessages: groupedMessages,
          hasMoreMessages: messages.length >= 20,
        ),
      );
    } catch (e) {
      emit(ForumError(message: 'Failed to load messages: ${e.toString()}'));
    }
  }

  Future<void> _onLoadOlderMessages(
    ForumLoadOlderMessages event,
    Emitter<ForumState> emit,
  ) async {
    if (state is! ForumLoaded) return;

    final currentState = state as ForumLoaded;
    // if (!currentState.hasMoreMessages || currentState.isLoadingOlder) return;

    emit(currentState.copyWith(isLoadingOlder: true));

    try {
      final oldestMessage = _allMessages.isNotEmpty ? _allMessages.last : null;
      await Future.delayed(const Duration(seconds: 3));
      final olderMessages = await _repository.getOlderMessages(
        before: oldestMessage?.createdAt ?? DateTime.now(),
      );

      _allMessages.addAll(olderMessages);
      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(
        currentState.copyWith(
          groupedMessages: groupedMessages,
          isLoadingOlder: false,
          hasMoreMessages: olderMessages.length >= 20,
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
    if (state is! ForumLoaded) return;

    final currentState = state as ForumLoaded;
    emit(currentState.copyWith(isSendingMessage: true));

    try {
      final sentMessage = await _repository.sendMessage(
        content: event.content,
        replyToMessageId: event.replyToMessageId,
      );

      _allMessages.insert(0, sentMessage);
      final groupedMessages = _groupMessagesByDate(_allMessages);

      emit(
        currentState.copyWith(
          groupedMessages: groupedMessages,
          isSendingMessage: false,
        ),
      );
    } catch (e) {
      emit(
        currentState.copyWith(
          isSendingMessage: false,
          error: 'Failed to send message: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onToggleLike(
    ForumToggleLike event,
    Emitter<ForumState> emit,
  ) async {
    if (state is! ForumLoaded) return;

    // Optimistic update
    final messageIndex = _allMessages.indexWhere(
      (m) => m.id == event.messageId,
    );
    if (messageIndex == -1) return;

    final message = _allMessages[messageIndex];

    final isCurrentlyLiked = message.isLiked;

    // // Update locally first (optimistic update)
    // final updatedLikedBy = List<String>.from(message.likedBy);
    // if (isCurrentlyLiked) {
    //   updatedLikedBy.remove(currentUserId);
    // } else {
    //   updatedLikedBy.add(currentUserId);
    // }

    final updatedMessage = message.copyWith(
      isLiked: !isCurrentlyLiked,
      reactionsCount:
          isCurrentlyLiked
              ? message.reactionsCount - 1
              : message.reactionsCount + 1,
    );

    _allMessages[messageIndex] = updatedMessage;

    final currentState = state as ForumLoaded;
    emit(
      currentState.copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
    );

    try {
      // Make API call
      await _repository.toggleLike(
        messageId: event.messageId,
        isLiking: !isCurrentlyLiked,
      );
    } catch (e) {
      // Revert optimistic update on error
      _allMessages[messageIndex] = message;
      emit(
        currentState.copyWith(
          groupedMessages: _groupMessagesByDate(_allMessages),
          error: 'Failed to update like: ${e.toString()}',
        ),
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
    final currentState = state as ForumLoaded;
    emit(
      currentState.copyWith(
        groupedMessages: _groupMessagesByDate(_allMessages),
      ),
    );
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
    List<ForumMessageEntity> messages,
  ) {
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
        .map((entry) => GroupedMessages(date: entry.key, messages: entry.value))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Latest dates first
  }

  @override
  Future<void> close() {
    _newMessagesSubscription?.cancel();
    _messageUpdatesSubscription?.cancel();
    return super.close();
  }
}
