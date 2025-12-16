import 'package:muta_app/features/coach/domain/entity/coach_entity.dart';

abstract interface class CoachGuidanceRepository {
  Future<CoachEntity> createCoachGuidance();
  Future<List<CoachEntity>> getCoachGuidance();
  Future<CoachEntity> updateCoachGuidance({required String coachGuidanceId});
  Future<dynamic> markCoachGuidanceAsDone({required String coachGuidanceId});
  Future<dynamic> markCoachGuidanceAsSeen({required String coachGuidanceId});
}

class CoachGuidanceRepositoryImpl implements CoachGuidanceRepository {
  @override
  Future<CoachEntity> createCoachGuidance() {
    // TODO: implement createCoachGuidance
    throw UnimplementedError();
  }

  @override
  Future<List<CoachEntity>> getCoachGuidance() {
    // TODO: implement getCoachGuidance
    throw UnimplementedError();
  }

  @override
  Future<dynamic> markCoachGuidanceAsDone({required String coachGuidanceId}) {
    // TODO: implement markCoachGuidanceAsDone
    throw UnimplementedError();
  }

  @override
  Future<dynamic> markCoachGuidanceAsSeen({required String coachGuidanceId}) {
    // TODO: implement markCoachGuidanceAsSeen
    throw UnimplementedError();
  }

  @override
  Future<CoachEntity> updateCoachGuidance({required String coachGuidanceId}) {
    // TODO: implement updateCoachGuidance
    throw UnimplementedError();
  }
}
