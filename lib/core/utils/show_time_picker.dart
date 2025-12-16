import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io' show Platform;

Future<TimeOfDay?> showAdaptiveTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) async {
  // --- Platform Check ---
  if (Platform.isIOS || Platform.isMacOS) {
    // --- iOS (CupertinoDatePicker - Time Mode) ---
    DateTime initialDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      initialTime.hour,
      initialTime.minute,
    );

    DateTime? selectedDateTime = initialDateTime;

    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return Container(
          height: 300, // A bit taller for better display
          padding: const EdgeInsets.only(top: 6.0),
          color: CupertinoColors.white,
          child: Column(
            children: [
              // Optional: Add a 'Done' button for a native feel
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CupertinoButton(
                    padding: const EdgeInsets.only(right: 15.0),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: const Text('Done'),
                  ),
                ],
              ),
              Expanded(
                child: CupertinoDatePicker(
                  // THIS IS THE KEY CHANGE: Use .time mode
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: initialDateTime,
                  // We don't need minimum/maximum dates here since we only care about time
                  onDateTimeChanged: (DateTime newDateTime) {
                    // This updates the selected time as the user scrolls
                    selectedDateTime = newDateTime;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    // Convert the selected DateTime back to TimeOfDay
    if (selectedDateTime != null) {
      return TimeOfDay(
        hour: selectedDateTime!.hour,
        minute: selectedDateTime!.minute,
      );
    }
    return null;
  } else {
    // --- Android/Material (Default Time Picker) ---
    return showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        // Ensures 24-hour format setting is respected on Android/Material
        final is24HourFormat = MediaQuery.of(context).alwaysUse24HourFormat;
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(alwaysUse24HourFormat: is24HourFormat),
          child: child!,
        );
      },
    );
  }
}
