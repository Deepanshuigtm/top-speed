import 'package:dartz/dartz.dart';

import '../../../../core/network/exceptions.dart';
import '../../domain/entities/auth_credentials.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  const AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Exception, bool>> login(AuthCredentials credentials) async {
    try {
      final model = AuthCredentialsModel.fromEntity(credentials);
      final result = await _remoteDataSource.login(model);
      return Right(result);
    } on ServerException catch (e) {
      return Left(e);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerException(message: e.toString()));
    }
  }
}
