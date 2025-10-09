class CoachEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String location;
  final String gender;
  final String? image;
  final bool isVerified;
  final List<String> specialties;
  final int yoe;

  CoachEntity({
    required this.firstName,
    required this.gender,
    required this.id,
    required this.image,
    required this.isVerified,
    required this.lastName,
    required this.location,
    required this.specialties,
    required this.yoe,
  });

  static CoachEntity sample = CoachEntity(
    yoe: 4,
    firstName: 'Ben',
    gender: "male",
    id: "122324",
    image: null,
    isVerified: false,
    lastName: "Chinedu",
    location: "Ebonyi",
    specialties: ['Weight Loss', 'Weight gain', 'Body building'],
  );
}
