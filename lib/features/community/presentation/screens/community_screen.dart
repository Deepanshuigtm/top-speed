import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../di/community_injector.dart';
import '../../domain/entities/news_article.dart';
import '../bloc/community_bloc.dart';
import '../bloc/community_event.dart';
import '../bloc/community_state.dart';

// ─── Static featured article (matches HTML hero card) ────────────────────────
const _featuredArticle = _FeaturedData(
  imageUrl:
      'https://images.unsplash.com/photo-1508098682722-e99c43a406b2?w=800&q=80',
  title: 'Newcastle Owners Criticized Over Club World Cup Funding',
  sourceBrand: 'talkSPORT',
  timeAgo: '47 min ago',
);

// ─── Static list articles (matches HTML list items) ──────────────────────────
const _staticArticles = [
  _ArticleData(
    teamLogoBgColor: Color(0xFF034694),
    teamLogoUrl:
        'https://upload.wikimedia.org/wikipedia/en/thumb/c/cc/Chelsea_FC.svg/1200px-Chelsea_FC.svg.png',
    title: "Chelsea Enters Race for Brighton's Joao Pero",
    sourceLogoUrl: 'https://i.pravatar.cc/32?img=20',
    sourceName: 'Reuters',
    timeAgo: '47 min ago',
  ),
  _ArticleData(
    teamLogoBgColor: Color(0xFF1E293B),
    teamLogoUrl: '',
    title: '',
    sourceLogoUrl: '',
    sourceName: '',
    timeAgo: '',
    isSkeleton: true,
  ),
];

const _tabs = ['LATEST', 'TRANSFER', 'TOP NEWS'];

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CommunityInjector.communityBloc()
        ..add(const FetchCommunityNews()),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          decoration: AppTheme.communityGradient,
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 32),
                      child: BlocBuilder<CommunityBloc, CommunityState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              // Featured card
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                child: _buildFeaturedCard(),
                              ),
                              const SizedBox(height: 24),
                              // News feed section
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                child: _buildNewsFeed(context, state),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── App bar ────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          // Shield / logo placeholder
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.communityAccent.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield_rounded,
                color: AppColors.communityAccent, size: 20),
          ),
          // Title — centred
          Expanded(
            child: Text(
              'News',
              textAlign: TextAlign.center,
              style: AppTheme.communityAppBarTitle,
            ),
          ),
          // Filter / settings icon
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/map'),
            child: const SizedBox(
              width: 32,
              height: 32,
              child: Icon(Icons.tune_rounded,
                  color: AppColors.textWhite, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Featured card ───────────────────────────────────────────────────────────
  Widget _buildFeaturedCard() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 4 / 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.communityCardBorder),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background image
                  Image.network(
                    _featuredArticle.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.communityBgStart,
                    ),
                  ),
                  // Gradient overlay
                  Container(decoration: AppTheme.communityFeaturedCardOverlay),
                  // Top row: badge + bookmark
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: AppTheme.communityBadgeDecoration,
                          child: Text(
                            'Latest News',
                            style: AppTheme.communityBadgeText,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.bookmark,
                            color: AppColors.textWhite, size: 28),
                      ],
                    ),
                  ),
                  // Bottom content
                  Positioned(
                    bottom: 24,
                    left: 24,
                    right: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _featuredArticle.title,
                          style: AppTheme.communityFeaturedHeadline,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              _featuredArticle.sourceBrand,
                              style: AppTheme.communitySourceBrand,
                            ),
                            const SizedBox(width: 6),
                            const Text('⚽',
                                style: TextStyle(fontSize: 18)),
                            const Spacer(),
                            Text(
                              _featuredArticle.timeAgo,
                              style: AppTheme.communityFeaturedTime,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Carousel dots
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i == 0
                    ? AppColors.communityDotActive
                    : AppColors.communityDotInactive,
              ),
            );
          }),
        ),
      ],
    );
  }

  // ─── News feed section ────────────────────────────────────────────────────────
  Widget _buildNewsFeed(BuildContext context, CommunityState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CommunityTabBar(selectedTab: state.selectedTab),
        const SizedBox(height: 24),
        if (state is CommunityLoading)
          ..._staticArticles.map((a) => _NewsListItem(data: a))
        else if (state is CommunityError)
          AppErrorWidget(
            message: state.message,
            onRetry: () =>
                context.read<CommunityBloc>().add(const FetchCommunityNews()),
          )
        else if (state is CommunityLoaded)
          ...state.articles.map((a) => _NewsArticleItem(article: a))
        else
          ..._staticArticles.map((a) => _NewsListItem(data: a)),
      ],
    );
  }
}

// ─── Tab bar ──────────────────────────────────────────────────────────────────
class _CommunityTabBar extends StatelessWidget {
  final int selectedTab;
  const _CommunityTabBar({required this.selectedTab});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.communityTabDivider),
        ),
      ),
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final isActive = i == selectedTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => context
                  .read<CommunityBloc>()
                  .add(ChangeCommunityTab(i)),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: isActive
                      ? const Border(
                          bottom: BorderSide(
                              color: AppColors.communityTabActive, width: 4))
                      : null,
                ),
                child: Text(
                  _tabs[i],
                  textAlign: TextAlign.center,
                  style: isActive
                      ? AppTheme.communityTabActive
                      : AppTheme.communityTabInactive,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── List item using domain entity (for loaded state) ────────────────────────
class _NewsArticleItem extends StatelessWidget {
  final NewsArticle article;
  const _NewsArticleItem({required this.article});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Team logo box
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFF034694),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.network(
              article.teamLogoUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.sports_soccer, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(width: 16),
          // Text content
          Expanded(
            child: SizedBox(
              height: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    article.title.toUpperCase(),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.communityItemHeadline,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 8,
                            backgroundImage: NetworkImage(article.source),
                          ),
                          const SizedBox(width: 6),
                          Text(article.source,
                              style: AppTheme.communityItemSource),
                        ],
                      ),
                      Text(article.timeAgo,
                          style: AppTheme.communityItemTime),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Static list item (matches HTML exactly) ─────────────────────────────────
class _NewsListItem extends StatelessWidget {
  final _ArticleData data;
  const _NewsListItem({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isSkeleton) return _buildSkeleton();

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Team logo box
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: data.teamLogoBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(8),
            child: data.teamLogoUrl.isNotEmpty
                ? Image.network(
                    data.teamLogoUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                        Icons.sports_soccer,
                        color: Colors.white,
                        size: 40),
                  )
                : const Icon(Icons.sports_soccer,
                    color: Colors.white, size: 40),
          ),
          const SizedBox(width: 16),
          // Text content
          Expanded(
            child: SizedBox(
              height: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.title.toUpperCase(),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.communityItemHeadline,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          if (data.sourceLogoUrl.isNotEmpty)
                            CircleAvatar(
                              radius: 8,
                              backgroundImage:
                                  NetworkImage(data.sourceLogoUrl),
                              onBackgroundImageError: (_, __) {},
                            ),
                          const SizedBox(width: 6),
                          Text(data.sourceName,
                              style: AppTheme.communityItemSource),
                        ],
                      ),
                      Text(data.timeAgo, style: AppTheme.communityItemTime),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton() {
    return Opacity(
      opacity: 0.5,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.communitySkeletonBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.communitySkeletonItem,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 96,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 14,
                      width: double.infinity * 0.75,
                      decoration: BoxDecoration(
                        color: AppColors.communitySkeletonItem,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      height: 14,
                      width: 160,
                      decoration: BoxDecoration(
                        color: AppColors.communitySkeletonItem,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 10,
                          width: 48,
                          decoration: BoxDecoration(
                            color: AppColors.communitySkeletonItem,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 48,
                          decoration: BoxDecoration(
                            color: AppColors.communitySkeletonItem,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Data classes ─────────────────────────────────────────────────────────────
class _FeaturedData {
  final String imageUrl;
  final String title;
  final String sourceBrand;
  final String timeAgo;
  const _FeaturedData({
    required this.imageUrl,
    required this.title,
    required this.sourceBrand,
    required this.timeAgo,
  });
}

class _ArticleData {
  final Color teamLogoBgColor;
  final String teamLogoUrl;
  final String title;
  final String sourceLogoUrl;
  final String sourceName;
  final String timeAgo;
  final bool isSkeleton;
  const _ArticleData({
    required this.teamLogoBgColor,
    required this.teamLogoUrl,
    required this.title,
    required this.sourceLogoUrl,
    required this.sourceName,
    required this.timeAgo,
    this.isSkeleton = false,
  });
}

// ─── Public body widget used by MainShellScreen (Lineup tab) ─────────────────
class CommunityTabBody extends StatelessWidget {
  const CommunityTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CommunityInjector.communityBloc()..add(const FetchCommunityNews()),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 0, 32),
                child: BlocBuilder<CommunityBloc, CommunityState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildFeaturedCard(),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildNewsFeed(context, state),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 4 / 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.communityCardBorder),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    _featuredArticle.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.communityBgStart),
                  ),
                  Container(
                      decoration: AppTheme.communityFeaturedCardOverlay),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: AppTheme.communityBadgeDecoration,
                          child: Text('Latest News',
                              style: AppTheme.communityBadgeText),
                        ),
                        const Spacer(),
                        const Icon(Icons.bookmark,
                            color: AppColors.textWhite, size: 28),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 24,
                    left: 24,
                    right: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_featuredArticle.title,
                            style: AppTheme.communityFeaturedHeadline),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(_featuredArticle.sourceBrand,
                                style: AppTheme.communitySourceBrand),
                            const SizedBox(width: 6),
                            const Text('⚽',
                                style: TextStyle(fontSize: 18)),
                            const Spacer(),
                            Text(_featuredArticle.timeAgo,
                                style: AppTheme.communityFeaturedTime),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i == 0
                    ? AppColors.communityDotActive
                    : AppColors.communityDotInactive,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildNewsFeed(BuildContext context, CommunityState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CommunityTabBar(selectedTab: state.selectedTab),
        const SizedBox(height: 24),
        if (state is CommunityLoading)
          ..._staticArticles.map((a) => _NewsListItem(data: a))
        else if (state is CommunityError)
          AppErrorWidget(
            message: state.message,
            onRetry: () => context
                .read<CommunityBloc>()
                .add(const FetchCommunityNews()),
          )
        else if (state is CommunityLoaded)
          ...state.articles.map((a) => _NewsArticleItem(article: a))
        else
          ..._staticArticles.map((a) => _NewsListItem(data: a)),
      ],
    );
  }
}
