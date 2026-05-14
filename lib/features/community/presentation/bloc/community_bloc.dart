import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_news_articles.dart';
import 'community_event.dart';
import 'community_state.dart';

const _tabCategories = ['latest', 'transfer', 'top'];

class CommunityBloc extends Bloc<CommunityEvent, CommunityState> {
  final GetNewsArticles _getNewsArticles;

  CommunityBloc(this._getNewsArticles) : super(const CommunityInitial()) {
    on<FetchCommunityNews>(_onFetch);
    on<ChangeCommunityTab>(_onChangeTab);
  }

  Future<void> _onFetch(
    FetchCommunityNews event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunityLoading(selectedTab: state.selectedTab));
    final result = await _getNewsArticles(event.category);
    result.fold(
      (failure) => emit(
          CommunityError(message: failure.toString(), selectedTab: state.selectedTab)),
      (articles) => emit(
          CommunityLoaded(articles: articles, selectedTab: state.selectedTab)),
    );
  }

  Future<void> _onChangeTab(
    ChangeCommunityTab event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunityLoading(selectedTab: event.tabIndex));
    final result =
        await _getNewsArticles(_tabCategories[event.tabIndex]);
    result.fold(
      (failure) => emit(CommunityError(
          message: failure.toString(), selectedTab: event.tabIndex)),
      (articles) => emit(CommunityLoaded(
          articles: articles, selectedTab: event.tabIndex)),
    );
  }
}
