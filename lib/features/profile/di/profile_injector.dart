import 'package:get_it/get_it.dart';

import '../data/datasources/profile_remote_datasource.dart';
import '../data/repositories/profile_repository_impl.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/usecases/get_user_profile.dart';
import '../presentation/bloc/profile_bloc.dart';

final _sl = GetIt.instance;

class ProfileInjector {
  ProfileInjector._();

  static void init() {
    _sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => const ProfileRemoteDataSourceImpl(),
    );

    _sl.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(remoteDataSource: _sl()),
    );

    _sl.registerLazySingleton<GetUserProfile>(
      () => GetUserProfile(_sl()),
    );
  }

  static ProfileBloc profileBloc() => ProfileBloc(getUserProfile: _sl());
}
