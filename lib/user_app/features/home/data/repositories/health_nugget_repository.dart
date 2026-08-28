import 'dart:async';

import 'package:muta_app/user_app/features/home/data/data_source/health_nugget_datasource/health_remote_datasource.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';

class HealthNuggetRepository implements IHealthNuggetRepository {
  final HealthNuggetRemoteDatasource healthNuggetRemoteDatasource;

  HealthNuggetRepository({required this.healthNuggetRemoteDatasource});

  final StreamController<HealthNuggetEntity> _healthNuggetStreamController =
      StreamController<HealthNuggetEntity>.broadcast();

  @override
  Stream<HealthNuggetEntity> get healthNuggetStream =>
      _healthNuggetStreamController.stream;

  @override
  Future<HealthNuggetEntity> getHealthNugget() async {
    final healthNuggetdto = await healthNuggetRemoteDatasource
        .getHealthNugget();
    final HealthNuggetEntity healthNuggetEntity = healthNuggetdto.toEntity();
    _healthNuggetStreamController.add(healthNuggetEntity);
    return healthNuggetEntity;
  }

  @override
  Future<void> increaseShareCount({required String id}) async {
    await healthNuggetRemoteDatasource.increaseDownloadCount(id: id);
  }

  @override
  Future<void> increaseDownloadCount({required String id}) async {
    await healthNuggetRemoteDatasource.increaseDownloadCount(id: id);
  }

  @override
  Future<void> likeAndUnlikeHealthNugget({required String id}) async {
    await healthNuggetRemoteDatasource.likeAndUnlikeHealthNugget(id: id);
  }
}
