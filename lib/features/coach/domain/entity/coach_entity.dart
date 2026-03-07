class CoachEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String location;
  final String gender;
  final String? image;
  final List<String> specialties;
  final int yoe;
  final bool isVerified;

  CoachEntity({
    required this.firstName,
    required this.gender,
    required this.id,
    required this.image,
    required this.lastName,
    required this.location,
    required this.specialties,
    required this.yoe,
    required this.isVerified,
  });
}
