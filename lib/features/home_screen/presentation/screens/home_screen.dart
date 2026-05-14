import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../widgets/speedometer_modal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: AppTheme.dashboardGradient,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                  child: Column(
                    children: [
                      _buildMonthlyEngagement(),
                      const SizedBox(height: 24),
                      _buildUpcomingActions(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Monthly Engagement card ───────────────────────────────────────────────
  Widget _buildMonthlyEngagement() {
    return _GlassCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Monthly Engagement', style: AppTheme.sectionTitle),
            const SizedBox(height: 40),
            _buildBarChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart() {
    return Column(
      children: [
        // Bars row – crossAxisAlignment.end bottom-aligns every column
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              _BarColumn(percentage: '22%', barHeight: 96),
              _BarColumn(percentage: '54%', barHeight: 112),
              _BarColumn(percentage: '36%', barHeight: 128),
              _BarColumn(
                percentage: '43%',
                barHeight: 112,
                isActive: true,
                tooltip: r'$3572.10',
              ),
            ],
          ),
        ),
        // Divider under bars
        Container(height: 1, color: AppColors.chartDivider),
        const SizedBox(height: 12),
        // Month labels
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('April', style: AppTheme.barLabel),
              Text('May', style: AppTheme.barLabel),
              Text('June', style: AppTheme.barLabel),
              Text('July', style: AppTheme.barLabelActive),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Upcoming Actions card ─────────────────────────────────────────────────
  Widget _buildUpcomingActions() {
    return _GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child:
                        Text('Upcoming Actions', style: AppTheme.cardTitle)),
                const Icon(Icons.chevron_right,
                    color: AppColors.textSubtitle, size: 20),
              ],
            ),
            const SizedBox(height: 24),
            const _ActionItem(
              iconBg: Color(0xFF2ECC71),
              icon: Icons.card_membership_rounded,
              title: 'Renew Membership',
              subtitle: 'Due in 3 days',
              price: r'$59.99',
            ),
            const SizedBox(height: 24),
            const _ActionItem(
              iconBg: Colors.white,
              icon: Icons.shopping_bag_rounded,
              iconColor: Colors.black,
              title: 'Buy Equipment',
              subtitle: 'Due May 21',
              price: r'$115.25',
            ),
            const SizedBox(height: 24),
            const _ActionItem(
              iconBg: Colors.black,
              icon: Icons.emoji_events_rounded,
              title: 'Pay League Fees',
              subtitle: 'Due May 30',
              price: r'$25.00',
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Glass card container ─────────────────────────────────────────────────────
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: AppTheme.glassCardDecoration,
          child: child,
        ),
      ),
    );
  }
}

// ─── Single bar column (bar + optional tooltip above) ─────────────────────────
class _BarColumn extends StatelessWidget {
  final String percentage;
  final double barHeight;
  final bool isActive;
  final String? tooltip;

  const _BarColumn({
    required this.percentage,
    required this.barHeight,
    this.isActive = false,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isActive && tooltip != null) ...[
          _TooltipBubble(text: tooltip!),
          const SizedBox(height: 8),
        ],
        Container(
          width: 56,
          height: barHeight,
          decoration: isActive
              ? AppTheme.glowBarDecoration
              : AppTheme.inactiveBarDecoration,
          child: Center(
            child: Text(
              percentage,
              style: isActive
                  ? AppTheme.barPercentageActive
                  : AppTheme.barPercentage,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Tooltip price bubble ─────────────────────────────────────────────────────
class _TooltipBubble extends StatelessWidget {
  final String text;
  const _TooltipBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: AppTheme.tooltipDecoration,
      child: Text(text, style: AppTheme.tooltipText),
    );
  }
}

// ─── Upcoming action list item ────────────────────────────────────────────────
class _ActionItem extends StatelessWidget {
  final Color iconBg;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String price;

  const _ActionItem({
    required this.iconBg,
    required this.icon,
    this.iconColor = Colors.white,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: const BorderRadius.all(Radius.circular(16)),
          ),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTheme.actionTitle),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTheme.actionSubtitle),
            ],
          ),
        ),
        Text(price, style: AppTheme.priceText),
      ],
    );
  }
}

// ─── Public body widget used by MainShellScreen (Explore tab) ────────────────
class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      child: Column(
        children: [
          _GlassCard(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Monthly Engagement', style: AppTheme.sectionTitle),
                  const SizedBox(height: 40),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            _BarColumn(percentage: '22%', barHeight: 96),
                            _BarColumn(percentage: '54%', barHeight: 112),
                            _BarColumn(percentage: '36%', barHeight: 128),
                            _BarColumn(
                              percentage: '43%',
                              barHeight: 112,
                              isActive: true,
                              tooltip: r'$3572.10',
                            ),
                          ],
                        ),
                      ),
                      Container(height: 1, color: AppColors.chartDivider),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('April', style: AppTheme.barLabel),
                            Text('May', style: AppTheme.barLabel),
                            Text('June', style: AppTheme.barLabel),
                            Text('July', style: AppTheme.barLabelActive),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Text('Upcoming Actions',
                              style: AppTheme.cardTitle)),
                      GestureDetector(
                        onTap: () => showSpeedometerModal(context),
                        child: const Icon(Icons.chevron_right,
                            color: AppColors.textSubtitle, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const _ActionItem(
                    iconBg: Color(0xFF2ECC71),
                    icon: Icons.card_membership_rounded,
                    title: 'Renew Membership',
                    subtitle: 'Due in 3 days',
                    price: r'$59.99',
                  ),
                  const SizedBox(height: 24),
                  const _ActionItem(
                    iconBg: Colors.white,
                    icon: Icons.shopping_bag_rounded,
                    iconColor: Colors.black,
                    title: 'Buy Equipment',
                    subtitle: 'Due May 21',
                    price: r'$115.25',
                  ),
                  const SizedBox(height: 24),
                  const _ActionItem(
                    iconBg: Colors.black,
                    icon: Icons.emoji_events_rounded,
                    title: 'Pay League Fees',
                    subtitle: 'Due May 30',
                    price: r'$25.00',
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
