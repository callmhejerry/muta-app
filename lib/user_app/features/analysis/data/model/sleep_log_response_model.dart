class SleepLogResponseModel {
  final String date;
  final num hours;

  SleepLogResponseModel({required this.date, required this.hours});

  factory SleepLogResponseModel.fromJson(Map<String, dynamic> json) {
    return SleepLogResponseModel(date: json['date'], hours: json['hours']);
  }

  static List<SleepLogResponseModel> toList(List sleepLogs) {
    return sleepLogs.map((log) => SleepLogResponseModel.fromJson(log)).toList();
  }
}
