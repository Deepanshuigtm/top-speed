import 'package:get_it/get_it.dart';

import '../../../core/network/dio_client.dart';
import '../data/datasources/auth_remote_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/login_user.dart';
import '../presentation/bloc/login_bloc.dart';

final _sl = GetIt.instance;

class LoginInjector {
  LoginInjector._();

  static void init() {
    _sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(DioClient.instance),
    );
    _sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(_sl<AuthRemoteDataSource>()),
    );
    _sl.registerLazySingleton(
      () => LoginUser(_sl<AuthRepository>()),
    );
  }

  static LoginBloc loginBloc() => LoginBloc(_sl<LoginUser>());
}
