import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_activity_entity.freezed.dart';
part 'today_activity_entity.g.dart';

@freezed
abstract class TodaysActivityEntity with _$TodaysActivityEntity {
  const factory TodaysActivityEntity({
    required int newChats,
    required int unreadMessages,
    required int calls,
    required int chats,
  }) = _TodaysActivityEntity;

  factory TodaysActivityEntity.fromJson(Map<String, dynamic> json) => _$TodaysActivityEntityFromJson(json);
}
