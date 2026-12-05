import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_insight.freezed.dart';

@freezed
abstract class QuickInsight with _$QuickInsight {
  const factory QuickInsight({
    required String key,
    required String title,
    required String value,
    required String message,
    required String status,
    int? progress,
    String? actionType,
    String? actionLabel,
  }) = _QuickInsight;
}
