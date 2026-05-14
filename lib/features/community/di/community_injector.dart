import 'package:get_it/get_it.dart';

import '../../../core/network/dio_client.dart';
import '../data/datasources/community_remote_datasource.dart';
import '../data/repositories/community_repository_impl.dart';
import '../domain/repositories/community_repository.dart';
import '../domain/usecases/get_news_articles.dart';
import '../presentation/bloc/community_bloc.dart';

final _sl = GetIt.instance;

class CommunityInjector {
  CommunityInjector._();

  static void init() {
    _sl.registerLazySingleton<CommunityRemoteDataSource>(
      () => CommunityRemoteDataSourceImpl(DioClient.instance),
    );
    _sl.registerLazySingleton<CommunityRepository>(
      () => CommunityRepositoryImpl(_sl<CommunityRemoteDataSource>()),
    );
    _sl.registerLazySingleton(
      () => GetNewsArticles(_sl<CommunityRepository>()),
    );
  }

  static CommunityBloc communityBloc() =>
      CommunityBloc(_sl<GetNewsArticles>());
}
