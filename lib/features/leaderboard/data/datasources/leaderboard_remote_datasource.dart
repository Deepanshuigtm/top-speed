import '../../../../core/network/dio_client.dart';
import '../../../../core/network/endpoints.dart';
import '../models/leaderboard_model.dart';

abstract class LeaderboardRemoteDataSource {
  Future<List<LeaderboardModel>> getLeaderboard();
}

class LeaderboardRemoteDataSourceImpl implements LeaderboardRemoteDataSource {
  final DioClient _client;

  const LeaderboardRemoteDataSourceImpl(this._client);

  @override
  Future<List<LeaderboardModel>> getLeaderboard() async {
    final response = await _client.get(Endpoints.leaderboard);
    final data = response.data as List<dynamic>;
    return data
        .map((e) => LeaderboardModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
