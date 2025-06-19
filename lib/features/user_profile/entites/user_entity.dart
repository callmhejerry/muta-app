class UserEntity {
  final String id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? image;
  final bool isVerified;
  final bool isRegistrationComplete;

  UserEntity({
    required this.email,
    required this.id,
    required this.image,
    required this.isRegistrationComplete,
    required this.isVerified,

    required this.firstName,
    required this.lastName,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'],
      email: json['email'] as String,
      image: json['image'] as String?, // nullable
      isVerified: json['isVerified'] as bool,
      isRegistrationComplete: json['isRegistrationComplete'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'email': email,
    'image': image,
    'isVerified': isVerified,
    'isRegistrationComplete': isRegistrationComplete,
  };
}
