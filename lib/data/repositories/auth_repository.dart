import 'package:dartz/dartz.dart';

import '../../core/errors/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, String?>> getSavedToken();

  Future<void> logout();
}


