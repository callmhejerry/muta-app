import 'package:muta_app/shared_features/coach/data/datasources/coach_verification_datasource.dart';

abstract class ICoachVerificationRepo {
  Future<bool> submitVerificationApplication({
    required FileUploadResult cert,
    required FileUploadResult id,
    required int yearsOfExperience,
    required String firstName,
    required String lastName,
  });
}

class FileUploadResult {
  final String fileUrl;
  final String filedId;

  FileUploadResult({required this.fileUrl, required this.filedId});
}

class CoachVerificationRepo implements ICoachVerificationRepo {
  final CoachVerificationDatasource coachVerificationDatasource;

  CoachVerificationRepo({required this.coachVerificationDatasource});

  @override
  Future<bool> submitVerificationApplication({
    required FileUploadResult cert,
    required FileUploadResult id,
    required int yearsOfExperience,
    required String firstName,
    required String lastName,
  }) async {
    await coachVerificationDatasource.submitVerificationApplication(
      firstName: firstName,
      lastName: lastName,
      yearsOfExperience: yearsOfExperience,
      id: id,
      cert: cert,
    );
    return true;
  }
}
