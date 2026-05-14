import '../../../../core/network/dio_client.dart';
import '../../../../core/network/endpoints.dart';
import '../models/news_article_model.dart';

abstract class CommunityRemoteDataSource {
  Future<List<NewsArticleModel>> getNewsArticles(String category);
}

class CommunityRemoteDataSourceImpl implements CommunityRemoteDataSource {
  final DioClient _client;

  const CommunityRemoteDataSourceImpl(this._client);

  @override
  Future<List<NewsArticleModel>> getNewsArticles(String category) async {
    final response = await _client.get(
      Endpoints.community,
      queryParameters: {'category': category},
    );
    final data = response.data as List<dynamic>;
    return data
        .map((e) => NewsArticleModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
