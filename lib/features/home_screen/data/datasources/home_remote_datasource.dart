import '../../../../core/network/dio_client.dart';
import '../../../../core/network/endpoints.dart';
import '../models/home_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeItemModel>> getHomeItems();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioClient _client;

  const HomeRemoteDataSourceImpl(this._client);

  @override
  Future<List<HomeItemModel>> getHomeItems() async {
    final response = await _client.get(Endpoints.home);
    final data = response.data as List<dynamic>;
    return data
        .map((e) => HomeItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
