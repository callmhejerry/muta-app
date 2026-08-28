import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';

abstract class IHealthNuggetRepository {
  Stream<HealthNuggetEntity> get healthNuggetStream;

  Future<HealthNuggetEntity> getHealthNugget();

  Future<void> increaseShareCount({required String id});

  Future<void> increaseDownloadCount({required String id});

  Future<void> likeAndUnlikeHealthNugget({required String id});
}
