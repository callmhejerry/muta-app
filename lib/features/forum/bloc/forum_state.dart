import 'package:equatable/equatable.dart';
import 'package:muta_app/features/forum/entity/grouped_messages.dart';

abstract class ForumState extends Equatable {
  const ForumState();

  @override
  List<Object?> get props => [];
}

class ForumInitial extends ForumState {}

class ForumLoading extends ForumState {}

class ForumLoaded extends ForumState {
  final List<GroupedMessages> groupedMessages;
  final bool hasMoreMessages;
  final bool isLoadingOlder;
  final bool isSendingMessage;
  final String? error;

  const ForumLoaded({
    required this.groupedMessages,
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
  }) {
    return ForumLoaded(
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

  const ForumError({required this.message});

  @override
  List<Object> get props => [message];
}
