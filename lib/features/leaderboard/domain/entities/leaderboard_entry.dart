import 'package:equatable/equatable.dart';

class LeaderboardEntry extends Equatable {
  final String id;
  final String name;
  final int rank;
  final double score;

  const LeaderboardEntry({
    required this.id,
    required this.name,
    required this.rank,
    required this.score,
  });

  @override
  List<Object?> get props => [id, name, rank, score];
}
