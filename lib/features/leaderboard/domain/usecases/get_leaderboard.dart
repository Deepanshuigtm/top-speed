import 'package:dartz/dartz.dart';

import '../entities/leaderboard_entry.dart';
import '../repositories/leaderboard_repository.dart';

class GetLeaderboard {
  final LeaderboardRepository repository;

  const GetLeaderboard(this.repository);

  Future<Either<Exception, List<LeaderboardEntry>>> call() {
    return repository.getLeaderboard();
  }
}
