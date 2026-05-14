import 'package:dartz/dartz.dart';

import '../entities/auth_credentials.dart';

abstract class AuthRepository {
  Future<Either<Exception, bool>> login(AuthCredentials credentials);
}
