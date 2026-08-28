import 'package:flutter/material.dart';

enum OrderStatus { pending, processing, sent, delivered }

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
    }
  }
}
