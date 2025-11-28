import 'package:dartz/dartz.dart';

import '../../core/errors/app_exception.dart';
import '../../core/errors/failure.dart';
import '../data_sources/local/auth_local_data_source.dart';
import '../data_sources/remote/mock_api_service.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.api,
    required this.localDataSource,
  });

  final MockApiService api;
  final AuthLocalDataSource localDataSource;

  @override
  Future<Either<Failure, String>> login({
    required String email,
    required String password,
  }) async {
    try {
      final token = await api.login(email: email, password: password);
      await localDataSource.saveToken(token);
      return Right(token);
    } on AppException catch (e) {
      return Left(Failure(e.message));
    } catch (_) {
      return const Left(Failure('Unexpected error'));
    }
  }

  @override
  Future<Either<Failure, String?>> getSavedToken() async {
    try {
      final token = await localDataSource.getToken();
      return Right(token);
    } catch (_) {
      return const Left(Failure('Failed to read token'));
    }
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearToken();
  }
}


