import 'package:flutter/material.dart';

extension TimeofDayExtension on TimeOfDay {
  String formatTimeOfDay(BuildContext context) {
    // Use MaterialLocalizations to get the formatted time string.
    // This automatically handles 12-hour vs. 24-hour format
    // based on the user's device settings and current locale.
    final materialLocalizations = MaterialLocalizations.of(context);
    return materialLocalizations.formatTimeOfDay(
      this,
      alwaysUse24HourFormat: false,
    );
    // NOTE: Setting alwaysUse24HourFormat: false here forces the 12-hour format
    // (with AM/PM) if the locale supports it, which matches your request "09:00 AM".
    // If you want it to be truly adaptive, omit the second argument.
  }

  int convertToSaveableFormat() {
    final int minutesSinceMidnight = hour * 60 + minute;
    return minutesSinceMidnight;
  }

  static TimeOfDay loadTimeOfDay(int minutesSinceMidnight) {
    // 2. Convert Minutes Back to TimeOfDay
    // The result of integer division (~) gives the hour.
    final int hour = minutesSinceMidnight ~/ 60;
    // The remainder (%) gives the minute.
    final int minute = minutesSinceMidnight % 60;

    return TimeOfDay(hour: hour, minute: minute);
  }
}
