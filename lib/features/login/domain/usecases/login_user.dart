import 'package:dartz/dartz.dart';

import '../entities/auth_credentials.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  const LoginUser(this.repository);

  Future<Either<Exception, bool>> call(AuthCredentials credentials) {
    return repository.login(credentials);
  }
}
