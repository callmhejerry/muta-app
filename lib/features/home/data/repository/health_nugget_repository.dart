import 'dart:async';

import 'package:muta_app/features/home/data/data_source/health_nugget_datasource/health_remote_datasource.dart';
import 'package:muta_app/features/home/entities/health_nugget_entity.dart';

class HealthNuggetRepository {
  final HealthNuggetRemoteDatasource healthNuggetRemoteDatasource;

  HealthNuggetRepository({required this.healthNuggetRemoteDatasource});

  final StreamController<HealthNuggetEntity> _healthNuggetStreamController =
      StreamController<HealthNuggetEntity>.broadcast();

  Stream<HealthNuggetEntity> get healthNuggetStream =>
      _healthNuggetStreamController.stream;

  Future<HealthNuggetEntity> getHealthNugget() async {
    final healthNuggetdto = await healthNuggetRemoteDatasource
        .getHealthNugget();
    final HealthNuggetEntity healthNuggetEntity = healthNuggetdto
        .toHealthNuggetEntity();
    _healthNuggetStreamController.add(healthNuggetEntity);
    return healthNuggetEntity;
  }

  Future<void> increaseShareCount({required String id}) async {
    await healthNuggetRemoteDatasource.increaseDownloadCount(id: id);
  }

  Future<void> increaseDownloadCount({required String id}) async {
    await healthNuggetRemoteDatasource.increaseDownloadCount(id: id);
  }

  Future<void> likeAndUnlikeHealthNugget({required String id}) async {
    await healthNuggetRemoteDatasource.likeAndUnlikeHealthNugget(id: id);
  }
}
