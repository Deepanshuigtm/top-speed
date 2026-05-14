import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../app/router.dart';
import '../../../features/community/presentation/screens/community_screen.dart';
import '../../../features/home_screen/presentation/screens/home_screen.dart';
import '../../../features/leaderboard/presentation/screens/leaderboard_screen.dart';

/// Persistent shell: shared header + Explore/Stats/Lineup tab bar on top.
/// Only the content area below switches via [IndexedStack].
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedTab = 0;
  static const List<String> _tabs = ['Home', 'Leaderboard', 'Community'];

  // Background gradient changes with the active tab so each section
  // retains its original design palette.
  static const List<BoxDecoration> _gradients = [
    AppTheme.dashboardGradient,
    AppTheme.dashboardGradient,
    AppTheme.communityGradient,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: _gradients[_selectedTab],
        child: SafeArea(
          child: Column(
            children: [
              // ── Persistent header + tab bar ─────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                child: Column(
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: 32),
                    _buildTabBar(),
                  ],
                ),
              ),
              // ── Swappable content area ──────────────────────────────────
              Expanded(
                child: IndexedStack(
                  index: _selectedTab,
                  children: const [
                    HomeTabBody(),
                    LeaderboardTabBody(),
                    CommunityTabBody(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Header: content differs per tab ──────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    // Tab 2 (Community/Lineup): shield + "News" + tune icon
    if (_selectedTab == 2) {
      return Row(
        children: [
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
          Expanded(
            child: Text(
              'News',
              textAlign: TextAlign.center,
              style: AppTheme.communityAppBarTitle,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, AppRouter.map),
            child: const SizedBox(
              width: 32,
              height: 32,
              child: Icon(Icons.tune_rounded,
                  color: AppColors.textWhite, size: 24),
            ),
          ),
        ],
      );
    }

    // Tabs 0 & 1: centred title + profile avatar
    final titles = ['Home', 'Leaderboard'];
    return Row(
      children: [
        const SizedBox(width: 36),
        Expanded(
          child: Text(
            titles[_selectedTab],
            textAlign: TextAlign.center,
            style: AppTheme.displayTitle,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, AppRouter.profile),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF6B7280)),
              color: const Color(0x80374151),
            ),
            child: const Icon(
              Icons.person_outline,
              size: 18,
              color: Color(0xFFD1D5DB),
            ),
          ),
        ),
      ],
    );
  }

  // ── Persistent tab bar: Explore | Stats | Lineup ────────────────────────────
  Widget _buildTabBar() {
    return Row(
      children: List.generate(_tabs.length, (i) {
        final isActive = i == _selectedTab;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedTab = i),
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    _tabs[i],
                    textAlign: TextAlign.center,
                    style:
                        isActive ? AppTheme.tabActive : AppTheme.tabInactive,
                  ),
                ),
                Container(
                  height: 2,
                  color: isActive ? Colors.white : AppColors.tabDivider,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
