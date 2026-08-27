// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_activity_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodaysActivityEntity _$TodaysActivityEntityFromJson(
  Map<String, dynamic> json,
) => _TodaysActivityEntity(
  newChats: (json['newChats'] as num).toInt(),
  unreadMessages: (json['unreadMessages'] as num).toInt(),
  calls: (json['calls'] as num).toInt(),
  chats: (json['chats'] as num).toInt(),
);

Map<String, dynamic> _$TodaysActivityEntityToJson(
  _TodaysActivityEntity instance,
) => <String, dynamic>{
  'newChats': instance.newChats,
  'unreadMessages': instance.unreadMessages,
  'calls': instance.calls,
  'chats': instance.chats,
};
