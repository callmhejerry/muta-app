class WeightTrendResponse {
  final double? currentWeight;
  final double? bmi;
  final double? previousWeight;
  final double? growthPercentage;
  final double? weightChangeKg;
  final String? trendDirection;
  final List<WeightPoint> dataPoints;

  WeightTrendResponse({
    required this.currentWeight,
    required this.previousWeight,
    required this.growthPercentage,
    required this.dataPoints,
    required this.trendDirection,
    required this.bmi,
    this.weightChangeKg,
  });

  factory WeightTrendResponse.fromJson(Map<String, dynamic> json) {
    var list = json['graph_data'] as List;
    List<WeightPoint> points = list
        .map((i) => WeightPoint.fromJson(i))
        .toList();

    return WeightTrendResponse(
      bmi: (json["summary"]?["bmi"] as num?)?.toDouble(),
      trendDirection: json['summary']?['trend_direction'],
      currentWeight: json['summary']?['current_weight']?.toDouble(),
      previousWeight: json['summary']?['previous_weight']?.toDouble(),
      growthPercentage: json['summary']?['growth_percentage']?.toDouble(),
      weightChangeKg: json['summary']?['weight_change_kg']?.toDouble(),
      dataPoints: points,
    );
  }
}

class WeightPoint {
  final DateTime date;
  final double? weight;
  final String label; // Use this for the bottom axis titles (e.g. "Dec", "Jan")

  WeightPoint({required this.date, required this.weight, required this.label});

  factory WeightPoint.fromJson(Map<String, dynamic> json) {
    return WeightPoint(
      date: DateTime.parse(json['date']),
      weight: (json['weight'] ?? json['bmi'])?.toDouble(),
      label: json['label'],
    );
  }
}
