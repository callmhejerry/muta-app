import 'package:muta_app/features/coach/data/datasources/coach_guidance_datasource.dart';
import 'package:muta_app/features/coach/domain/entity/coach_guidance_entity.dart';

abstract interface class CoachGuidanceRepository {
  Future<CoachGuidanceEntity> createCoachGuidance({
    required String message,
    required String userId,
  });
  Future<List<CoachGuidanceEntity>> getCoachGuidance();
  Future<dynamic> updateCoachGuidance({
    required String coachGuidanceId,
    required String message,
  });
  Future<dynamic> markCoachGuidanceAsDone({required String coachGuidanceId});
  Future<dynamic> markCoachGuidanceAsSeen({required String coachGuidanceId});
}

class CoachGuidanceRepositoryImpl implements CoachGuidanceRepository {
  final CoachGuidanceDatasource coachGuidanceDatasource;

  CoachGuidanceRepositoryImpl({required this.coachGuidanceDatasource});

  @override
  Future<CoachGuidanceEntity> createCoachGuidance({
    required String message,
    required String userId,
  }) async {
    final response = await coachGuidanceDatasource.createCoachGuidance(
      guidance: message,
      userId: userId,
    );
    return CoachGuidanceEntity(
      createdAt: DateTime.parse(response.createdAt),
      id: response.id,
      status: CoachGuidanceStatus.values.byName(response.status),
      text: response.text,
    );
  }

  @override
  Future<List<CoachGuidanceEntity>> getCoachGuidance() async {
    final response = await coachGuidanceDatasource.getCoachGuidance();
    return response
        .map(
          (response) => CoachGuidanceEntity(
            createdAt: DateTime.parse(response.createdAt),
            id: response.id,
            status: CoachGuidanceStatus.values.byName(response.status),
            text: response.text,
          ),
        )
        .toList();
  }

  @override
  Future<dynamic> markCoachGuidanceAsDone({required String coachGuidanceId}) {
    return coachGuidanceDatasource.markCoachGuidanceAsDone(
      coachGuidanceId: coachGuidanceId,
    );
  }

  @override
  Future<dynamic> markCoachGuidanceAsSeen({required String coachGuidanceId}) {
    // TODO: implement markCoachGuidanceAsSeen
    throw UnimplementedError();
  }

  @override
  Future<dynamic> updateCoachGuidance({
    required String coachGuidanceId,
    required String message,
  }) async {
    return coachGuidanceDatasource.updateCoachGuidance(
      coachGuidanceId: coachGuidanceId,
      message: message,
    );
  }
}
