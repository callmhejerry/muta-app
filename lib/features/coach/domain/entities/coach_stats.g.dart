// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoachStats _$CoachStatsFromJson(Map<String, dynamic> json) => _CoachStats(
  totalChats: (json['totalChats'] as num).toInt(),
  totalAudioCalls: (json['totalAudioCalls'] as num).toInt(),
  totalVideoCalls: (json['totalVideoCalls'] as num).toInt(),
  totalSubs: (json['totalSubs'] as num).toInt(),
  statsDay: $enumDecode(_$StatsDayEnumMap, json['statsDay']),
  clients: (json['clients'] as num).toInt(),
  chats: (json['chats'] as num).toInt(),
  audioCalls: (json['audioCalls'] as num).toInt(),
  vidoeCalls: (json['vidoeCalls'] as num).toInt(),
);

Map<String, dynamic> _$CoachStatsToJson(_CoachStats instance) =>
    <String, dynamic>{
      'totalChats': instance.totalChats,
      'totalAudioCalls': instance.totalAudioCalls,
      'totalVideoCalls': instance.totalVideoCalls,
      'totalSubs': instance.totalSubs,
      'statsDay': _$StatsDayEnumMap[instance.statsDay]!,
      'clients': instance.clients,
      'chats': instance.chats,
      'audioCalls': instance.audioCalls,
      'vidoeCalls': instance.vidoeCalls,
    };

const _$StatsDayEnumMap = {
  StatsDay.today: 'today',
  StatsDay.yesterday: 'yesterday',
  StatsDay.last7Days: 'last7Days',
  StatsDay.last30Days: 'last30Days',
};
