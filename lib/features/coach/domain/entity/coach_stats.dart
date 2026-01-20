class CoachStats {
  final int totalChats;
  final int totalAudioCalls;
  final int totalVideoCalls;
  final int totalSubs;
  final StatsDay statsDay;
  final int clients;
  final int chats;
  final int audioCalls;
  final int vidoeCalls;

  CoachStats({
    required this.audioCalls,
    required this.chats,
    required this.clients,
    required this.statsDay,
    required this.totalAudioCalls,
    required this.totalChats,
    required this.totalSubs,
    required this.totalVideoCalls,
    required this.vidoeCalls,
  });
}

enum StatsDay { today, yesterday, last7Days, last30Days }
