import 'package:equatable/equatable.dart';

import '../../domain/entities/news_article.dart';

abstract class CommunityState extends Equatable {
  final int selectedTab;
  const CommunityState({this.selectedTab = 0});

  @override
  List<Object?> get props => [selectedTab];
}

class CommunityInitial extends CommunityState {
  const CommunityInitial() : super(selectedTab: 0);
}

class CommunityLoading extends CommunityState {
  const CommunityLoading({super.selectedTab});
}

class CommunityLoaded extends CommunityState {
  final List<NewsArticle> articles;

  const CommunityLoaded({required this.articles, super.selectedTab});

  @override
  List<Object?> get props => [articles, selectedTab];
}

class CommunityError extends CommunityState {
  final String message;

  const CommunityError({required this.message, super.selectedTab});

  @override
  List<Object?> get props => [message, selectedTab];
}
