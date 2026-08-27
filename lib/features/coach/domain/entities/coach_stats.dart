import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_stats.freezed.dart';
part 'coach_stats.g.dart';

enum StatsDay { today, yesterday, last7Days, last30Days }

@freezed
abstract class CoachStats with _$CoachStats {
  const factory CoachStats({
    required int totalChats,
    required int totalAudioCalls,
    required int totalVideoCalls,
    required int totalSubs,
    required StatsDay statsDay,
    required int clients,
    required int chats,
    required int audioCalls,
    required int vidoeCalls,
  }) = _CoachStats;

  factory CoachStats.fromJson(Map<String, dynamic> json) => _$CoachStatsFromJson(json);
}
