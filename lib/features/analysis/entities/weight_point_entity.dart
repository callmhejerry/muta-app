class WeightPointEntity {
  final DateTime day; // X-axis: 1, 2, 3... 30
  final double weight; // Y-axis: 66.0 ... 100.0
  final String label;

  WeightPointEntity({
    required this.day,
    required this.weight,
    required this.label,
  });
}
