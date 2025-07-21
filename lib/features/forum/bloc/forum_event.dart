import 'package:equatable/equatable.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

sealed class ForumEvent extends Equatable {
  const ForumEvent();

  @override
  List<Object?> get props => [];
}

class ForumInitialLoad extends ForumEvent {}

class ForumLoadOlderMessages extends ForumEvent {}

class ForumSendMessage extends ForumEvent {
  final String content;
  final String? replyToMessageId;

  const ForumSendMessage({required this.content, this.replyToMessageId});

  @override
  List<Object?> get props => [content, replyToMessageId];
}

class ForumToggleLike extends ForumEvent {
  final String messageId;

  const ForumToggleLike({required this.messageId});

  @override
  List<Object> get props => [messageId];
}

class ForumRefresh extends ForumEvent {}

class ForumMessageReceived extends ForumEvent {
  final ForumMessageEntity message;

  const ForumMessageReceived({required this.message});

  @override
  List<Object> get props => [message];
}

class ForumMessageUpdated extends ForumEvent {
  final ForumMessageEntity message;

  const ForumMessageUpdated({required this.message});

  @override
  List<Object> get props => [message];
}
