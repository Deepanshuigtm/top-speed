import 'package:dartz/dartz.dart';

import '../../../../core/network/exceptions.dart';
import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/repositories/leaderboard_repository.dart';
import '../datasources/leaderboard_remote_datasource.dart';

class LeaderboardRepositoryImpl implements LeaderboardRepository {
  final LeaderboardRemoteDataSource _remoteDataSource;

  const LeaderboardRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Exception, List<LeaderboardEntry>>> getLeaderboard() async {
    try {
      final result = await _remoteDataSource.getLeaderboard();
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
