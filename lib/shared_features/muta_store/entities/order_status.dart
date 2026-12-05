import 'package:flutter/material.dart';

enum OrderStatus {
  pending,
  processing,
  sent,
  delivered,
  cancelled;

  /// Orders can be cancelled until they have been shipped (#32).
  bool get canCancel =>
      this == OrderStatus.pending || this == OrderStatus.processing;

  String get label => switch (this) {
    OrderStatus.pending => 'Pending',
    OrderStatus.processing => 'Processing',
    OrderStatus.sent => 'Shipped',
    OrderStatus.delivered => 'Delivered',
    OrderStatus.cancelled => 'Cancelled',
  };
}

extension OrderColorExtension on OrderStatus {
  Color toColor() {
    switch (this) {
      case OrderStatus.pending:
        return Color(0xff9CA3AF);
      case OrderStatus.processing:
        return Color(0xffFFA726);
      case OrderStatus.sent:
        return Color(0xff2979FF);
      case OrderStatus.delivered:
        return Color(0xff00C49A);
      case OrderStatus.cancelled:
        return Color(0xffFF5252);
    }
  }
}
