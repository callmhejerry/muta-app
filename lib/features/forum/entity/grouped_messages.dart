import 'package:equatable/equatable.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

class GroupedMessages extends Equatable {
  final DateTime date;
  final List<ForumMessageEntity> messages;

  const GroupedMessages({required this.date, required this.messages});

  @override
  List<Object> get props => [date, messages];
}
