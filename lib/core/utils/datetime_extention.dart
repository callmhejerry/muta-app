import 'package:intl/intl.dart';

extension XDatetime on DateTime {
  String formatDateWithTodayLabel() {
    final now = DateTime.now();
    final isToday = year == now.year && month == now.month && day == now.day;

    final formatted = DateFormat('E d').format(this); // e.g., "Mon 12"

    return isToday ? 'Today, $formatted' : formatted;
  }
}
