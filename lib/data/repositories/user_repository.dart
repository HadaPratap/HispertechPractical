import 'package:dartz/dartz.dart';

import '../../core/errors/failure.dart';
import '../models/user_model.dart';

abstract class UserRepository {
  Future<Either<Failure, List<UserModel>>> getUsers();
}


