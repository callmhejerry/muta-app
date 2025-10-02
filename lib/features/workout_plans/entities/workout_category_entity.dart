class WorkoutCategoryEntity {
  final String title;
  final String id;

  WorkoutCategoryEntity({required this.id, required this.title});

  factory WorkoutCategoryEntity.fromJson(Map<String, dynamic> json) {
    return WorkoutCategoryEntity(
      id: json['_id'],
      title: json['title'] ?? json['name'] ?? '',
    );
  }

  static WorkoutCategoryEntity sample = WorkoutCategoryEntity(
    id: "",
    title: "Burn out",
  );
}
