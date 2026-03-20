import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/calculate_bmi.dart';

abstract class ProfileEntity {
  final String gender;

  ProfileEntity({required this.gender});
  static ProfileEntity get sample {
    throw UnimplementedError(
      'Concrete subclasses must provide their own static "identifier"',
    );
  }

  Map<String, dynamic> toJson();
}

class UserProfileEntity extends ProfileEntity {
  final String? age;
  final Map<String, dynamic>? weight;
  final Map<String, dynamic>? height;

  final List<String> fitnessGoal;
  final FitnessLevel fitnessLevel;

  String? bmi() {
    if (weight == null) return null;
    if (height == null) return null;
    if (weight!['value'] == null) return null;
    if (height!['value'] == null) return null;
    return calculateBMI(
      height!['value'].toString(),
      weight!["value"].toString(),
    );
  }

  UserProfileEntity({
    required this.age,
    required this.fitnessGoal,
    required this.fitnessLevel,
    required super.gender,
    required this.height,
    required this.weight,
  });

  factory UserProfileEntity.fromJson(Map<String, dynamic> json) {
    return UserProfileEntity(
      age: json['age'],
      fitnessGoal: List<String>.from(json['fitnessGoal']),
      fitnessLevel: FitnessLevel.fromJson(json['fitnessLevel']),
      gender: json['gender'],
      height: json['height'],
      weight: json['weight'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'age': age,
      'fitnessGoal': fitnessGoal,
      'fitnessLevel': fitnessLevel.toJson(),
      'gender': gender,
      'height': height,
      'weight': weight,
    };
  }
}

class CoachVerification {
  final CoachVerificationStatus status;
  final String? reviewedAt;
  final String? submittedAt;
  final VerificationDocument? coachCertificate;
  final VerificationDocument? governmentIssuedId;

  CoachVerification({
    required this.coachCertificate,
    required this.reviewedAt,
    required this.status,
    required this.submittedAt,
    required this.governmentIssuedId,
  });

  factory CoachVerification.fromJson(Map<String, dynamic> json) {
    return CoachVerification(
      governmentIssuedId: json['governmentIssuedId'] == null
          ? null
          : VerificationDocument.fromJson(json['governmentIssuedId']),
      coachCertificate: json['coachCertificate'] == null
          ? null
          : VerificationDocument.fromJson(json['coachCertificate']),
      reviewedAt: json['reviewdAt'],
      status: CoachVerificationStatus.values.byName(json['status']),
      submittedAt: json['submittedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status.name,
      'reviewedAt': reviewedAt,
      'submittedAt': submittedAt,
      'coachCertificate': coachCertificate?.toJson(),
      'governmentIssuedId': governmentIssuedId?.toJson(),
    };
  }
}

class VerificationDocument {
  final String? imageUrl;
  final String? publicId;

  VerificationDocument({required this.imageUrl, required this.publicId});

  factory VerificationDocument.fromJson(Map<String, dynamic> json) {
    return VerificationDocument(
      imageUrl: json['imageUrl'],
      publicId: json['publicId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl, 'publicId': publicId};
  }
}

enum CoachVerificationStatus { pending, accepted, rejected }

class CoachProfileEntity extends ProfileEntity {
  final String yearsOfExperience;
  final String location;
  final List<String> specialty;
  final CoachVerification? coachVerification;

  CoachProfileEntity({
    required super.gender,
    required this.location,
    required this.specialty,
    required this.yearsOfExperience,
    required this.coachVerification,
  });

  factory CoachProfileEntity.fromJson(Map<String, dynamic> json) {
    return CoachProfileEntity(
      gender: json['gender'],
      location: json['location'],
      coachVerification: json['coachVerification'] != null
          ? CoachVerification.fromJson(json['coachVerification'])
          : null,
      specialty: List<String>.from(json['specialty']),
      yearsOfExperience: json['yearsOfExperience'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'location': location,
      'specialty': specialty,
      'yearsOfExperience': yearsOfExperience,
      'coachVerification': coachVerification?.toJson(),
    };
  }
}
