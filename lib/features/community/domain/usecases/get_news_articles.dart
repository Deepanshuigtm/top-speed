import 'package:dartz/dartz.dart';

import '../entities/news_article.dart';
import '../repositories/community_repository.dart';

class GetNewsArticles {
  final CommunityRepository repository;

  const GetNewsArticles(this.repository);

  Future<Either<Exception, List<NewsArticle>>> call(String category) {
    return repository.getNewsArticles(category);
  }
}
