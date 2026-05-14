import 'package:get_it/get_it.dart';

import '../../../core/network/dio_client.dart';
import '../data/datasources/home_remote_datasource.dart';
import '../data/repositories/home_repository_impl.dart';
import '../domain/repositories/home_repository.dart';
import '../domain/usecases/get_home_data.dart';
import '../presentation/bloc/home_bloc.dart';

final _sl = GetIt.instance;

class HomeInjector {
  HomeInjector._();

  static void init() {
    _sl.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(DioClient.instance),
    );
    _sl.registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(_sl<HomeRemoteDataSource>()),
    );
    _sl.registerLazySingleton(
      () => GetHomeData(_sl<HomeRepository>()),
    );
  }

  static HomeBloc homeBloc() => HomeBloc(_sl<GetHomeData>());
}
