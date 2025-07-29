bool hasPassed(DateTime target) {
  final now = DateTime.now();

  // Truncate both now and target to year, month, day, hour, and minute
  final nowTrimmed = DateTime(
    now.year,
    now.month,
    now.day,
    now.hour,
    now.minute,
  );
  final targetTrimmed = DateTime(
    target.year,
    target.month,
    target.day,
    target.hour,
    target.minute,
  );

  return targetTrimmed.isBefore(nowTrimmed);
}
