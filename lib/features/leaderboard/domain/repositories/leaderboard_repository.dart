import 'package:dartz/dartz.dart';

import '../entities/leaderboard_entry.dart';

abstract class LeaderboardRepository {
  Future<Either<Exception, List<LeaderboardEntry>>> getLeaderboard();
}
