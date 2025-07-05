import 'package:muta_app/features/home/data/data_source/health_nugget_datasource/health_remote_datasource.dart';
import 'package:muta_app/features/home/entities/health_nugget_entity.dart';

class HealthNuggetRepository {
  final HealthNuggetRemoteDatasource healthNuggetRemoteDatasource;

  HealthNuggetRepository({required this.healthNuggetRemoteDatasource});

  Future<HealthNuggetEntity> getHealthNugget() async {
    final healthNuggetdto =
        await healthNuggetRemoteDatasource.getHealthNugget();
    return healthNuggetdto.toHealthNuggetEntity();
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
