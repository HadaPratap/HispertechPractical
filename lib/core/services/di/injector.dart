import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../bloc/auth/auth_bloc.dart';
import '../../../bloc/users/users_bloc.dart';
import '../../../bloc/video/video_call_bloc.dart';
import '../../../data/data_sources/local/auth_local_data_source.dart';
import '../../../data/data_sources/local/user_local_data_source.dart';
import '../../../data/data_sources/remote/mock_api_service.dart';
import '../../../data/repositories/auth_repository_impl.dart';
import '../../../data/repositories/user_repository_impl.dart';
import '../../../data/repositories/video_repository_impl.dart';
import '../../services/platform/video_platform_service.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Core
  getIt.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(connectTimeout: const Duration(seconds: 5))),
  );

  getIt.registerLazySingleton<MockApiService>(() => MockApiService());

  // Local data sources
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(),
  );

  // Platform services
  getIt.registerLazySingleton<VideoPlatformService>(
    () => VideoPlatformService(),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepositoryImpl>(
    () => AuthRepositoryImpl(
      api: getIt<MockApiService>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<UserRepositoryImpl>(
    () => UserRepositoryImpl(
      api: getIt<MockApiService>(),
      localDataSource: getIt<UserLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<VideoRepositoryImpl>(
    () => VideoRepositoryImpl(
      api: getIt<MockApiService>(),
      platformService: getIt<VideoPlatformService>(),
    ),
  );

  // Blocs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(authRepository: getIt<AuthRepositoryImpl>()),
  );
  getIt.registerFactory<UsersBloc>(
    () => UsersBloc(userRepository: getIt<UserRepositoryImpl>()),
  );
  getIt.registerFactory<VideoCallBloc>(
    () => VideoCallBloc(videoRepository: getIt<VideoRepositoryImpl>()),
  );
}


