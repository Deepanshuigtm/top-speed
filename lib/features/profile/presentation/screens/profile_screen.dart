import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../di/profile_injector.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProfileInjector.profileBloc()..add(const LoadProfile()),
      child: Scaffold(
        backgroundColor: AppColors.profileBg,
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const LoadingWidget();
              }
              if (state is ProfileError) {
                return AppErrorWidget(
                  message: state.message,
                  onRetry: () =>
                      context.read<ProfileBloc>().add(const LoadProfile()),
                );
              }
              if (state is ProfileLoaded) {
                return _ProfileBody(profile: state.profile);
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

// ─── Main body ────────────────────────────────────────────────────────────────
class _ProfileBody extends StatelessWidget {
  final UserProfile profile;
  const _ProfileBody({required this.profile});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeaderSection(profile: profile),
          const SizedBox(height: 32),
          _PlanCard(profile: profile),
          const SizedBox(height: 24),
          _SettingsGroup(
            items: [
              _SettingsItem(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Help',
              ),
              _SettingsItem(
                icon: Icons.settings_outlined,
                label: 'Account settings',
              ),
              _SettingsItem(
                icon: Icons.description_outlined,
                label: 'Documents & statements',
              ),
              _SettingsItem(
                icon: Icons.inbox_outlined,
                label: 'Inbox',
                badgeCount: profile.inboxCount > 0
                    ? profile.inboxCount
                    : null,
              ),
            ],
          ),
          const SizedBox(height: 24),
          _SettingsGroup(
            items: [
              _SettingsItem(
                icon: Icons.verified_user_outlined,
                label: 'Security',
              ),
              _SettingsItem(
                icon: Icons.visibility_outlined,
                label: 'Privacy',
              ),
              _SettingsItem(
                icon: Icons.notifications_outlined,
                label: 'Notifications',
              ),
              _SettingsItem(
                icon: Icons.palette_outlined,
                label: 'Appearance',
              ),
            ],
          ),
          const SizedBox(height: 32),
          // ── Logout button ─────────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () async {
                await AuthService.logout();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouter.login,
                    (_) => false,
                  );
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0x1AEF4444),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0x33EF4444),
                    width: 1,
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded,
                        color: Color(0xFFEF4444), size: 20),
                    SizedBox(width: 10),
                    Text(
                      'Log Out',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─── Header section ───────────────────────────────────────────────────────────
class _HeaderSection extends StatelessWidget {
  final UserProfile profile;
  const _HeaderSection({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar + action buttons row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile avatar 128×128, rounded-2xl (16px radius)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: profile.avatarUrl.startsWith('http')
                  ? Image.network(
                      profile.avatarUrl,
                      width: 128,
                      height: 128,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          _AvatarPlaceholder(size: 128),
                    )
                  : _AvatarPlaceholder(size: 128),
            ),

            const SizedBox(width: 16),

            // Action buttons — right column, fills remaining width
            Expanded(
              child: Column(
                children: [
                  // "Get paid with QR"
                  _ActionButton(
                    icon: const Icon(
                      Icons.qr_code_scanner_rounded,
                      size: 20,
                      color: AppColors.profileIconColor,
                    ),
                    label: 'Get paid with QR',
                    textStyle: AppTheme.profileButtonText,
                  ),
                  const SizedBox(height: 12),
                  // "Upgrade to PRO"
                  _ActionButton(
                    icon: const Icon(
                      Icons.shield_rounded,
                      size: 20,
                      color: AppColors.profileProIcon,
                    ),
                    label: 'Upgrade to PRO',
                    textStyle: AppTheme.profileProButtonText,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Name + verified badge
        Row(
          children: [
            Text(profile.name, style: AppTheme.profileName),
            if (profile.isVerified) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.verified_rounded,
                size: 24,
                color: AppColors.profileVerifiedBlue,
              ),
            ],
          ],
        ),
        const SizedBox(height: 2),
        Text(profile.username, style: AppTheme.profileUsername),
      ],
    );
  }
}

// ─── Plan card ────────────────────────────────────────────────────────────────
class _PlanCard extends StatelessWidget {
  final UserProfile profile;
  const _PlanCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.profileCardDecoration(radius: 40),
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Card illustration placeholder (80×52)
          Container(
            width: 80,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.profileButtonBg,
              borderRadius: BorderRadius.circular(8),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2D3748), Color(0xFF1A202C)],
              ),
            ),
            child: const Icon(
              Icons.credit_card_rounded,
              color: AppColors.profileIconColor,
              size: 28,
            ),
          ),
          const SizedBox(width: 20),
          // Plan text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(profile.planName, style: AppTheme.profilePlanTitle),
              const SizedBox(height: 2),
              Text(profile.planRenewalDate,
                  style: AppTheme.profilePlanSubtitle),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Settings group card ──────────────────────────────────────────────────────
class _SettingsGroup extends StatelessWidget {
  final List<_SettingsItem> items;
  const _SettingsGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.profileCardDecoration(radius: 32),
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: items,
      ),
    );
  }
}

// ─── Single settings row ──────────────────────────────────────────────────────
class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int? badgeCount;

  const _SettingsItem({
    required this.icon,
    required this.label,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        splashColor: Colors.white.withValues(alpha: 0.05),
        highlightColor: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          child: Row(
            children: [
              // Icon
              Icon(icon, size: 24, color: AppColors.profileIconColor),
              const SizedBox(width: 16),
              // Label
              Expanded(
                child: Text(label, style: AppTheme.profileSettingsLabel),
              ),
              // Optional badge (e.g. Inbox)
              if (badgeCount != null)
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: AppColors.profileInboxBadge,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$badgeCount',
                    style: AppTheme.profileBadgeText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Action button (Get paid / Upgrade) ──────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final TextStyle textStyle;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: AppTheme.profileButtonDecoration.copyWith(
            boxShadow: const [
              BoxShadow(
                color: AppColors.profileInnerBorder,
                offset: Offset(0, 1),
                blurRadius: 1,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(width: 8),
              Text(label, style: textStyle),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Avatar placeholder ───────────────────────────────────────────────────────
class _AvatarPlaceholder extends StatelessWidget {
  final double size;
  const _AvatarPlaceholder({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      color: const Color(0xFF1F2937), // gray-800
      child: const Icon(Icons.person_rounded,
          size: 56, color: AppColors.profileIconColor),
    );
  }
}
