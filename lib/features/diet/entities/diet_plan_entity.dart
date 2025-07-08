class DietPlanEntity {
  final String id;
  final String planTitle;
  final String planDescription;
  final num calories;
  final int rating;
  final int users;
  final String? image;
  final List<String> tags;
  final String category;

  const DietPlanEntity({
    required this.id,
    required this.calories,
    required this.category,
    required this.image,
    required this.planDescription,
    required this.planTitle,
    required this.rating,
    required this.tags,
    required this.users,
  });

  static DietPlanEntity sample = DietPlanEntity(
    calories: 200,
    category: "Weight gain",
    id: '12345555',
    image: null,
    planDescription:
        "Fuel your gains with clean, high-protein meals designed to build lean muscle without excess fat. Perfect for strength training and toning goals.",
    planTitle: "Lean Muscle meal plan",
    rating: 20,
    tags: ["weight gain", "fat loss", "health", 'ulcer patient'],
    users: 1000000000,
  );

  static List<DietPlanEntity> sampleLists = List.generate(
    12,
    (index) => DietPlanEntity.sample,
  );
}
