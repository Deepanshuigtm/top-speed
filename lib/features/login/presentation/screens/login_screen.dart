import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../di/login_injector.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginInjector.loginBloc(),
      child: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginNavigateHome) {
            Navigator.pushReplacementNamed(context, AppRouter.home);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.loginBgEnd,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: AppTheme.loginGradient,
            child: SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  _buildCentralVisual(),
                  _buildContent(),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── Status bar + "Dating" title ─────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('9:41', style: AppTheme.loginStatusText),
              const Row(
                children: [
                  Icon(Icons.signal_cellular_alt,
                      size: 16, color: AppColors.textWhite),
                  SizedBox(width: 4),
                  Icon(Icons.wifi_rounded, size: 16, color: AppColors.textWhite),
                  SizedBox(width: 4),
                  Icon(Icons.battery_full_rounded,
                      size: 16, color: AppColors.textWhite),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Dating', style: AppTheme.loginAppTitle),
        ],
      ),
    );
  }

  // ─── Two overlapping capsule portraits with floating labels ───────────────────
  Widget _buildCentralVisual() {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = min(constraints.maxWidth, 400.0);
          final h = w * 5 / 4;
          final pW = w * 0.55; // portrait width = 55% of container
          final pH = pW * 1.5; // portrait height = aspect 2:3

          // Absolute positions matching the HTML (percentage-based)
          final leftTop = h * 0.10;
          final leftLeft = w * 0.10;
          final rightTop = h * 0.25;
          final rightRight = w * 0.05;

          return Center(
            child: SizedBox(
              width: w,
              height: h,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // ── Left portrait (z below) ──────────────────────────────
                  Positioned(
                    top: leftTop,
                    left: leftLeft,
                    child: _NeonPortrait(
                      width: pW,
                      height: pH,
                      isPink: true,
                      imageUrl: 'https://i.pravatar.cc/400?img=11',
                    ),
                  ),
                  // "❤️ Chats" label
                  Positioned(
                    top: leftTop - 18,
                    left: leftLeft - 16,
                    child: const _GlassLabel(emoji: '❤️', text: 'Chats'),
                  ),
                  // "💛 Friends" label
                  Positioned(
                    top: leftTop + pH + 10,
                    left: leftLeft,
                    child: const _GlassLabel(emoji: '💛', text: 'Friends'),
                  ),
                  // ── Right portrait (z above) ─────────────────────────────
                  Positioned(
                    top: rightTop,
                    right: rightRight,
                    child: _NeonPortrait(
                      width: pW,
                      height: pH,
                      isPink: false,
                      imageUrl: 'https://i.pravatar.cc/400?img=5',
                    ),
                  ),
                  // "▶️ Short term Fun" label
                  Positioned(
                    top: rightTop - 26,
                    right: rightRight - 8,
                    child: const _GlassLabel(
                        emoji: '▶️', text: 'Short term Fun'),
                  ),
                  // "❤️ Relationship" label
                  Positioned(
                    top: rightTop + pH - 42,
                    right: rightRight - 26,
                    child:
                        const _GlassLabel(emoji: '❤️', text: 'Relationship'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── Headline + subtitle ──────────────────────────────────────────────────────
  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Column(
        children: [
          Text(
            'Meet, Match, Connect,\nFall in Love Today',
            textAlign: TextAlign.center,
            style: AppTheme.loginHeadline,
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Text(
              'Meet, match, and connect — your journey to love starts today.',
              textAlign: TextAlign.center,
              style: AppTheme.loginSubtitleText,
            ),
          ),
        ],
      ),
    );
  }

  // ─── "Already have an account? Log in" + "Get Started" button ─────────────────
  Widget _buildFooter() {
    return Builder(
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left: sign-in text
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Already have an', style: AppTheme.loginFooterNote),
                Row(
                  children: [
                    Text('account? ', style: AppTheme.loginFooterNote),
                    GestureDetector(
                      onTap: () => context
                          .read<LoginBloc>()
                          .add(const LogInTapped()),
                      child: Text('Log in', style: AppTheme.loginLinkText),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 16),
            // Right: Get Started gradient button
            Expanded(
              child: GestureDetector(
                onTap: () => context
                    .read<LoginBloc>()
                    .add(const GetStartedTapped()),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: AppTheme.loginButtonDecoration,
                  child: Text(
                    'Get Started',
                    textAlign: TextAlign.center,
                    style: AppTheme.loginButtonLabel,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Capsule portrait with neon glow ─────────────────────────────────────────
class _NeonPortrait extends StatelessWidget {
  final double width;
  final double height;
  final bool isPink;
  final String imageUrl;

  const _NeonPortrait({
    required this.width,
    required this.height,
    required this.isPink,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        isPink ? const Color(0x4DFF00D4) : const Color(0x4D9D00FF);

    return Container(
      width: width,
      height: height,
      decoration: isPink
          ? AppTheme.loginNeonPinkGlow()
          : AppTheme.loginNeonPurpleGlow(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(150),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: isPink
                    ? AppColors.loginNeonPink.withValues(alpha: 0.3)
                    : AppColors.loginNeonPurple.withValues(alpha: 0.3),
                child: const Icon(Icons.person,
                    color: AppColors.textWhite, size: 64),
              ),
            ),
            // Neon border overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(150),
                border: Border.all(color: borderColor, width: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Glass floating label ──────────────────────────────────────────────────────
class _GlassLabel extends StatelessWidget {
  final String emoji;
  final String text;

  const _GlassLabel({required this.emoji, required this.text});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: AppTheme.loginLabelDecoration,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Text(text, style: AppTheme.loginFloatingLabel),
            ],
          ),
        ),
      ),
    );
  }
}
