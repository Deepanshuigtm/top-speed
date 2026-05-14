import '../../domain/entities/news_article.dart';

class NewsArticleModel extends NewsArticle {
  const NewsArticleModel({
    required super.id,
    required super.title,
    required super.source,
    required super.imageUrl,
    required super.teamLogoUrl,
    required super.teamLogoBgColor,
    required super.timeAgo,
    required super.category,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    return NewsArticleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      source: json['source'] as String,
      imageUrl: json['image_url'] as String,
      teamLogoUrl: json['team_logo_url'] as String,
      teamLogoBgColor: json['team_logo_bg'] as String,
      timeAgo: json['time_ago'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'source': source,
        'image_url': imageUrl,
        'team_logo_url': teamLogoUrl,
        'team_logo_bg': teamLogoBgColor,
        'time_ago': timeAgo,
        'category': category,
      };
}
