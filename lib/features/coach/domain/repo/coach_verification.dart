import 'package:muta_app/features/coach/data/coach_verification_datasource.dart';

abstract class ICoachVerificationRepo {}

class CoachVerificationRepo implements ICoachVerificationRepo {
  final CoachVerificationDatasource coachVerificationDatasource;

  CoachVerificationRepo({required this.coachVerificationDatasource});
}
