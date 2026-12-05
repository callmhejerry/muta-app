import 'package:muta_app/client/app_client.dart';

import '../../domain/entities/quick_insight.dart';

class QuickInsightsRepository {
  const QuickInsightsRepository(this._client);

  final AppClient _client;

  Future<(String, List<QuickInsight>)> load() async {
    final response = await _client.get(path: '/users/quick-stats');
    final data = Map<String, dynamic>.from(response['data']['message'] as Map);
    final insights = [
      for (final insight in (data['insights'] as List? ?? []).whereType<Map>())
        _parseInsight(insight),
    ];
    return (data['headline']?.toString() ?? '', insights);
  }

  QuickInsight _parseInsight(Map<dynamic, dynamic> json) {
    final action = json['action'];
    return QuickInsight(
      key: json['key']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      status: json['status']?.toString() ?? 'ok',
      progress: (json['progress'] as num?)?.toInt(),
      actionType: action is Map ? action['type']?.toString() : null,
      actionLabel: action is Map ? action['label']?.toString() : null,
    );
  }
}
