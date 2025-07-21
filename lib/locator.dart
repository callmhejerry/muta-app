import 'package:get_it/get_it.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/features/authentication/model/datasource/auth_datasource.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/features/diet/data/repository/diet_repository.dart';
import 'package:muta_app/features/diet/data/repository/i_diet_repository.dart';
import 'package:muta_app/features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/challenge_remote_datasource.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/local_challenge_datasource.dart';
import 'package:muta_app/features/home/data/data_source/health_nugget_datasource/health_remote_datasource.dart';
import 'package:muta_app/features/home/data/repository/challenge_repository.dart';
import 'package:muta_app/features/home/data/repository/health_nugget_repository.dart';
import 'package:muta_app/features/muta_store/data/datasource/cart_datasource.dart';
import 'package:muta_app/features/muta_store/data/datasource/product_datasource.dart';
import 'package:muta_app/features/muta_store/data/respository/product_repository.dart';
import 'package:muta_app/features/shared/file_upload/file_upload_datasource.dart';
import 'package:muta_app/features/user_profile/model/datasource/user_datasource.dart';
import 'package:muta_app/features/user_profile/model/datasource/user_local_datasource.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';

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

  sl.registerLazySingleton<UserDatasource>(
    () => UserDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<UserLocalDatasource>(() => UserLocalDatasource());
  sl.registerLazySingleton<FileUploadDatasource>(
    () => FileUploadDatasource(client: sl()),
  );
  sl.registerLazySingleton<LocalChallengeDatasource>(
    () => LocalChallengeDatasource(),
  );
  sl.registerLazySingleton<HealthNuggetRemoteDatasource>(
    () => HealthNuggetRemoteDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<ChallengeRemoteDatasource>(
    () => ChallengeRemoteDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<DietRemoteDatasource>(
    () => DietRemoteDatasource(appClient: sl()),
  );

  sl.registerLazySingleton<CartDatasource>(
    () => CartDatasource(appClient: sl()),
  );

  sl.registerLazySingleton<ProductDatasource>(
    () => ProductDatasource(appClient: sl()),
  );
}

void registerRepositories() {
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      authDatasource: sl(),
      authKeyManager: sl(),
      userRepository: sl(),
    ),
  );

  sl.registerLazySingleton<UserRepository>(
    () => UserRepository(
      userDatasource: sl(),
      userLocalDatasource: sl(),
      fileUploadDatasource: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => ChallengeRepository(
      localChallengeDatasource: sl(),
      remoteChallengeDatasource: sl(),
    ),
  );

  sl.registerLazySingleton<HealthNuggetRepository>(
    () => HealthNuggetRepository(healthNuggetRemoteDatasource: sl()),
  );

  sl.registerLazySingleton<IDietRepository>(
    () => DietRepository(dietRemoteDatasource: sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepository(productDatasource: sl()),
  );
  sl.registerLazySingleton<ForumRepository>(() => ForumRepositoryImpl());
}
