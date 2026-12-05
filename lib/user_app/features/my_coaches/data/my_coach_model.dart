/// A coach the Premium user is subscribed to (#10, #11).
class MyCoachModel {
  final String id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? image;
  final List<String> specialty;
  final int yearsOfExperience;
  final String? location;
  final bool isVerified;
  final bool isPrimary;
  final String? chatRoomId;

  const MyCoachModel({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.image,
    this.specialty = const [],
    this.yearsOfExperience = 0,
    this.location,
    this.isVerified = false,
    this.isPrimary = false,
    this.chatRoomId,
  });

  String get fullName {
    final name = '${firstName ?? ''} ${lastName ?? ''}'.trim();
    return name.isEmpty ? 'Coach' : name;
  }

  factory MyCoachModel.fromJson(Map<String, dynamic> json) {
    final image = json['image'];
    return MyCoachModel(
      id: json['_id']?.toString() ?? '',
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      image: image is Map ? image['imageUrl'] as String? : null,
      specialty: (json['specialty'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      yearsOfExperience: (json['yearsOfExperience'] as num?)?.toInt() ?? 0,
      location: json['location'] as String?,
      isVerified: json['isVerifiedCoach'] == true,
      isPrimary: json['isPrimary'] == true,
      chatRoomId: json['chatRoomId']?.toString(),
    );
  }
}

class MyCoachesResult {
  final List<MyCoachModel> coaches;
  final bool isPremium;
  final int maxCoaches;

  const MyCoachesResult({
    required this.coaches,
    required this.isPremium,
    required this.maxCoaches,
  });

  bool get canAddMore => isPremium && coaches.length < maxCoaches;
}
