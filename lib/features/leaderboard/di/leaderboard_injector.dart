import 'package:get_it/get_it.dart';

import '../../../core/network/dio_client.dart';
import '../data/datasources/leaderboard_remote_datasource.dart';
import '../data/repositories/leaderboard_repository_impl.dart';
import '../domain/repositories/leaderboard_repository.dart';
import '../domain/usecases/get_leaderboard.dart';
import '../presentation/bloc/leaderboard_bloc.dart';

final _sl = GetIt.instance;

class LeaderboardInjector {
  LeaderboardInjector._();

  static void init() {
    _sl.registerLazySingleton<LeaderboardRemoteDataSource>(
      () => LeaderboardRemoteDataSourceImpl(DioClient.instance),
    );
    _sl.registerLazySingleton<LeaderboardRepository>(
      () => LeaderboardRepositoryImpl(_sl<LeaderboardRemoteDataSource>()),
    );
    _sl.registerLazySingleton(
      () => GetLeaderboard(_sl<LeaderboardRepository>()),
    );
  }

  static LeaderboardBloc leaderboardBloc() =>
      LeaderboardBloc(_sl<GetLeaderboard>());
}
