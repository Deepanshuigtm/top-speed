import 'package:get_it/get_it.dart';

import '../data/datasources/map_remote_datasource.dart';
import '../data/repositories/map_repository_impl.dart';
import '../domain/repositories/map_repository.dart';
import '../domain/usecases/get_map_locations.dart';
import '../presentation/bloc/map_bloc.dart';

final _sl = GetIt.instance;

class MapInjector {
  MapInjector._();

  static void init() {
    _sl.registerLazySingleton<MapRemoteDataSource>(
      () => const MapRemoteDataSourceImpl(),
    );
    _sl.registerLazySingleton<MapRepository>(
      () => MapRepositoryImpl(_sl<MapRemoteDataSource>()),
    );
    _sl.registerLazySingleton(
      () => GetMapLocations(_sl<MapRepository>()),
    );
  }

  static MapBloc mapBloc() => MapBloc(_sl<GetMapLocations>());
}
