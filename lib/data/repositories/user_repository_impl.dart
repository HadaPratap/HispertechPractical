import 'package:dartz/dartz.dart';

import '../../core/errors/app_exception.dart';
import '../../core/errors/failure.dart';
import '../data_sources/local/user_local_data_source.dart';
import '../data_sources/remote/mock_api_service.dart';
import '../models/user_model.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({
    required this.api,
    required this.localDataSource,
  });

  final MockApiService api;
  final UserLocalDataSource localDataSource;

  @override
  Future<Either<Failure, List<UserModel>>> getUsers() async {
    try {
      final users = await api.getUsers();
      await localDataSource.cacheUsers(users);
      return Right(users);
    } on AppException catch (e) {
      // Try offline cache
      final cached = await localDataSource.getCachedUsers();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(Failure(e.message));
    } catch (_) {
      final cached = await localDataSource.getCachedUsers();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return const Left(Failure('Unexpected error while loading users'));
    }
  }
}


