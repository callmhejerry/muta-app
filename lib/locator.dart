import 'package:get_it/get_it.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/features/authentication/model/datasource/auth_datasource.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';

final sl = GetIt.instance;

void setupLocator() {
  registerDataSources();
  registerRepositories();
}

void registerDataSources() {
  sl.registerLazySingleton<AppClient>(() => AppClient());
  sl.registerLazySingleton<AuthDatasource>(
    () => AuthDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<AuthKeyManager>(() => AuthKeyManager());
}

void registerRepositories() {
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepository(authDatasource: sl(), authKeyManager: sl()),
  );
}
