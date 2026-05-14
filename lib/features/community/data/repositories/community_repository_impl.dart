import 'package:dartz/dartz.dart';

import '../../../../core/network/exceptions.dart';
import '../../domain/entities/news_article.dart';
import '../../domain/repositories/community_repository.dart';
import '../datasources/community_remote_datasource.dart';

class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityRemoteDataSource _remoteDataSource;

  const CommunityRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Exception, List<NewsArticle>>> getNewsArticles(
      String category) async {
    try {
      final result = await _remoteDataSource.getNewsArticles(category);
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
