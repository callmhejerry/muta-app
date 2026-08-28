import 'package:equatable/equatable.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';

class GroupedMessages extends Equatable {
  final DateTime date;
  final bool isNew;
  final List<ForumMessageEntity> messages;

  const GroupedMessages({
    required this.date,
    required this.messages,
    this.isNew = false,
  });

  @override
  List<Object> get props => [date, messages];
}
