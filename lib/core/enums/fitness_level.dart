enum FitnessLevel {
  beginner,
  intermediate,
  advanced;

  // Method to convert the enum value to a String (for JSON serialization)
  String toJson() =>
      name; // 'name' property gives the string representation of the enum value

  // Static method to create an enum value from a String (for JSON deserialization)
  static FitnessLevel fromJson(String jsonString) {
    return FitnessLevel.values.firstWhere(
      (e) => e.name == jsonString,
      orElse:
          () =>
              FitnessLevel
                  .beginner, // Provide a default or throw an error if not found
    );
  }
}
