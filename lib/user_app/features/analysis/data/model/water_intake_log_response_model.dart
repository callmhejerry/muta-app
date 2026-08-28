class WaterIntakeLogResponseModel {
  final String date;
  final num litres;
  WaterIntakeLogResponseModel({required this.date, required this.litres});

  factory WaterIntakeLogResponseModel.fromJson(Map<String, dynamic> json) {
    return WaterIntakeLogResponseModel(
      date: json['date'],
      litres: json['litres'],
    );
  }
}
