import '../../domain/entities/leaderboard_entry.dart';

class LeaderboardModel extends LeaderboardEntry {
  const LeaderboardModel({
    required super.id,
    required super.name,
    required super.rank,
    required super.score,
  });

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      rank: json['rank'] as int,
      score: (json['score'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'rank': rank,
        'score': score,
      };
}
