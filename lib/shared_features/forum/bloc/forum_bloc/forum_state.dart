import 'package:equatable/equatable.dart';
import 'package:muta_app/shared_features/forum/entity/forum_chat_entity.dart';
import 'package:muta_app/shared_features/forum/entity/grouped_messages.dart';

abstract class ForumState extends Equatable {
  final ForumChatEntity? forumModel;
  final List<GroupedMessages> groupedMessages;
  const ForumState({required this.forumModel, required this.groupedMessages});

  @override
  List<Object?> get props => [];
}

class ForumInitial extends ForumState {
  const ForumInitial({
    required super.forumModel,
    required super.groupedMessages,
  });

  ForumInitial copyWith({List<GroupedMessages>? messages}) {
    return ForumInitial(
      forumModel: forumModel,
      groupedMessages: messages ?? groupedMessages,
    );
  }
}

class ForumLoading extends ForumState {
  const ForumLoading({
    required super.forumModel,
    required super.groupedMessages,
  });

  ForumLoading copyWith({
    ForumChatEntity? forumModel,
    List<GroupedMessages>? groupedMessages,
  }) {
    return ForumLoading(
      forumModel: forumModel ?? this.forumModel,
      groupedMessages: groupedMessages ?? this.groupedMessages,
    );
  }
}

class ForumLoaded extends ForumState {
  final bool hasMoreMessages;
  final bool isLoadingOlder;
  final bool isSendingMessage;
  final String? error;

  const ForumLoaded({
    required super.forumModel,
    required super.groupedMessages,
    this.hasMoreMessages = true,
    this.isLoadingOlder = false,
    this.isSendingMessage = false,
    this.error,
  });

  ForumLoaded copyWith({
    List<GroupedMessages>? groupedMessages,
    bool? hasMoreMessages,
    bool? isLoadingOlder,
    bool? isSendingMessage,
    String? error,
    ForumChatEntity? forum,
  }) {
    return ForumLoaded(
      forumModel: forum ?? forumModel,
      groupedMessages: groupedMessages ?? this.groupedMessages,
      hasMoreMessages: hasMoreMessages ?? this.hasMoreMessages,
      isLoadingOlder: isLoadingOlder ?? this.isLoadingOlder,
      isSendingMessage: isSendingMessage ?? this.isSendingMessage,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    groupedMessages,
    hasMoreMessages,
    isLoadingOlder,
    isSendingMessage,
    error,
  ];
}

class ForumError extends ForumState {
  final String message;

  const ForumError({
    required this.message,
    required super.forumModel,
    required super.groupedMessages,
  });

  ForumError copyWith({
    String? message,
    ForumChatEntity? forumModel,
    List<GroupedMessages>? groupedMessages,
  }) {
    return ForumError(
      message: message ?? this.message,
      forumModel: forumModel ?? this.forumModel,
      groupedMessages: groupedMessages ?? this.groupedMessages,
    );
  }

  @override
  List<Object> get props => [message];
}
