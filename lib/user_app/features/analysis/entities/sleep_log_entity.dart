class SleepLogEntity {
  final DateTime date;
  final int hours;

  SleepLogEntity({required this.date, required this.hours});

  factory SleepLogEntity.fromJson(Map<String, dynamic> json) {
    return SleepLogEntity(
      date: DateTime.parse(json['date']).toLocal(),
      hours: json['hours'],
    );
  }
}
