import 'package:equatable/equatable.dart';

class NewsArticle extends Equatable {
  final String id;
  final String title;
  final String source;
  final String imageUrl;
  final String teamLogoUrl;
  final String teamLogoBgColor;
  final String timeAgo;
  final String category;

  const NewsArticle({
    required this.id,
    required this.title,
    required this.source,
    required this.imageUrl,
    required this.teamLogoUrl,
    required this.teamLogoBgColor,
    required this.timeAgo,
    required this.category,
  });

  @override
  List<Object?> get props =>
      [id, title, source, imageUrl, teamLogoUrl, teamLogoBgColor, timeAgo, category];
}
