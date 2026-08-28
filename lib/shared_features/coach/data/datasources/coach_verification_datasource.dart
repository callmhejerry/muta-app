import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_verification.dart';

class CoachVerificationDatasource {
  final AppClient appClient;

  CoachVerificationDatasource({required this.appClient});

  Future<dynamic> submitVerificationApplication({
    required String firstName,
    required String lastName,
    required int yearsOfExperience,
    required FileUploadResult id,
    required FileUploadResult cert,
  }) async {
    final data = {
      'firstName': firstName,
      'yearsOfExperience': yearsOfExperience,
      'lastName': lastName,
      'governmentIssuedId': {'imageUrl': id.fileUrl, 'publicId': id.filedId},
      'coachCertificate': {'imageUrl': cert.fileUrl, 'publicId': cert.filedId},
    };
    final response = await appClient.post(
      path: '/users/coach-verification-apply',
      data: data,
    );

    return response;
  }
}
