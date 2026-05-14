import 'package:dartz/dartz.dart';

import '../entities/news_article.dart';

abstract class CommunityRepository {
  Future<Either<Exception, List<NewsArticle>>> getNewsArticles(String category);
}
