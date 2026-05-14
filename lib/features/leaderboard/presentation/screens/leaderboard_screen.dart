import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

// ─── Static dummy data matching the HTML ─────────────────────────────────────
const _podiumUsers = [
  _PodiumUser(rank: 3, name: 'Alex', avatarUrl: 'https://i.pravatar.cc/150?img=3'),
  _PodiumUser(rank: 1, name: 'Sam', avatarUrl: 'https://i.pravatar.cc/150?img=1'),
  _PodiumUser(rank: 2, name: 'Jordan', avatarUrl: 'https://i.pravatar.cc/150?img=2'),
];

const _listUsers = [
  _ListUser(rank: 4, name: 'Wade Warren', country: 'America', points: '85 PTS'),
  _ListUser(rank: 5, name: 'Jenny Wilson', country: 'Canada', points: '80 PTS'),
  _ListUser(rank: 6, name: 'Robert Fox', country: 'England', points: '75 PTS'),
  _ListUser(rank: 7, name: 'Kristin Watson', country: 'France', points: '70 PTS'),
];

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: AppTheme.dashboardGradient,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // _buildHeader(context),
                        // const SizedBox(height: 20),
                        _buildPodium(),
                        const SizedBox(height: 24),
                        _buildList(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header ─────────────────────────────────────────────────────────────────
//   Widget _buildHeader(BuildContext context) {
//     return Row(
//       children: [
//         // Avatar
//         Container(
//           width: 48,
//           height: 48,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             color: Color(0x33FFFFFF),
//           ),
//           clipBehavior: Clip.antiAlias,
//           child: Image.network(
//             'https://i.pravatar.cc/100?img=10',
//             fit: BoxFit.cover,
//             errorBuilder: (_, __, ___) => const Icon(
//               Icons.person,
//               color: AppColors.textWhite,
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Welcome Back', style: AppTheme.lbWelcomeLabel),
//               Text('Shahinur Rahman', style: AppTheme.lbUserName),
//             ],
//           ),
//         ),
//         // Menu button
//         Container(
//           width: 40,
//           height: 40,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             color: Color(0x1AFFFFFF),
//           ),
//           child: const Icon(Icons.apps_rounded,
//               color: AppColors.textWhite, size: 22),
//         ),
//       ],
//     );
//   }

  // ─── Podium section ──────────────────────────────────────────────────────────
  Widget _buildPodium() {
    // Order on screen: rank3 | rank1 | rank2
    final ordered = [_podiumUsers[0], _podiumUsers[1], _podiumUsers[2]];
    final heights = [80.0, 160.0, 120.0]; // cube pillar heights
    final avatarSizes = [64.0, 80.0, 64.0];
    final extraAvatarLift = [0.0, 16.0, 0.0]; // rank1 avatar is higher

    return SizedBox(
      height: 300,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Purple glow at base
          Positioned(
            bottom: 0,
            child: Container(
              width: 280,
              height: 80,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.purple.withValues(alpha: 0.5),
                    AppColors.purple.withValues(alpha: 0.0),
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(3, (i) {
              return _PodiumColumn(
                user: ordered[i],
                pillarHeight: heights[i],
                avatarSize: avatarSizes[i],
                avatarExtraLift: extraAvatarLift[i],
              );
            }),
          ),
        ],
      ),
    );
  }

  // ─── List section ────────────────────────────────────────────────────────────
  Widget _buildList() {
    return Column(
      children: _listUsers.map((u) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _LeaderboardCard(user: u),
        );
      }).toList(),
    );
  }
}

// ─── Podium column ────────────────────────────────────────────────────────────
class _PodiumColumn extends StatelessWidget {
  final _PodiumUser user;
  final double pillarHeight;
  final double avatarSize;
  final double avatarExtraLift;

  const _PodiumColumn({
    required this.user,
    required this.pillarHeight,
    required this.avatarSize,
    required this.avatarExtraLift,
  });

  @override
  Widget build(BuildContext context) {
    const double sideWidth = 16;
    const double topHeight = 28;
    const double cubeWidth = 80;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Avatar + rank badge (sits above pillar)
          SizedBox(
            height: 100 + avatarExtraLift,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Avatar circle
                  Container(
                    width: avatarSize,
                    height: avatarSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      user.avatarUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const ColoredBox(
                        color: AppColors.purpleLight,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                  ),
                  // Rank badge (top-right)
                  Positioned(
                    top: 0,
                    right: -2,
                    child: Container(
                      width: avatarSize == 80 ? 28 : 24,
                      height: avatarSize == 80 ? 28 : 24,
                      decoration: const BoxDecoration(
                        color: AppColors.purple,
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(
                          BorderSide(color: Colors.white, width: 2),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${user.rank}',
                          style: GoogleFonts.inter(
                            fontSize: avatarSize == 80 ? 12 : 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 3-D cube pillar
          SizedBox(
            width: cubeWidth + sideWidth,
            height: pillarHeight,
            child: Stack(
              children: [
                // Front face
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    width: cubeWidth,
                    height: pillarHeight,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.cubeFront1, AppColors.cubeFront2],
                      ),
                      border: Border(
                        left: BorderSide(
                            color: Color(0xCCFFFFFF), width: 1),
                      ),
                    ),
                  ),
                ),
                // Side face
                Positioned(
                  left: cubeWidth,
                  top: 0,
                  child: Transform(
                    alignment: Alignment.centerLeft,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(0),
                    child: CustomPaint(
                      size: Size(sideWidth, pillarHeight),
                      painter: _SideFacePainter(),
                    ),
                  ),
                ),
                // Top face
                Positioned(
                  top: -topHeight * 0.5,
                  left: 0,
                  child: Transform(
                    alignment: Alignment.topLeft,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateX(_degToRad(60)),
                    child: Container(
                      width: cubeWidth,
                      height: topHeight,
                      color: AppColors.cubeTop,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static double _degToRad(double deg) => deg * 3.14159265 / 180;
}

// Custom painter for the skewed right side face
class _SideFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.cubeSide;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height * 0.3)
      ..lineTo(size.width, size.height * 1.3)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Leaderboard list card ────────────────────────────────────────────────────
class _LeaderboardCard extends StatelessWidget {
  final _ListUser user;
  const _LeaderboardCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.lbCardDecoration,
      child: Row(
        children: [
          SizedBox(
            width: 20,
            child: Text(
              '${user.rank}',
              textAlign: TextAlign.center,
              style: AppTheme.lbRank,
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFF3F4F6),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://i.pravatar.cc/100?img=${user.rank + 10}',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person, color: AppColors.purple),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: AppTheme.lbCardName),
                const SizedBox(height: 2),
                Text(user.country, style: AppTheme.lbCardCountry),
              ],
            ),
          ),
          Text(user.points, style: AppTheme.lbPoints),
        ],
      ),
    );
  }
}

// ─── Data models ──────────────────────────────────────────────────────────────
class _PodiumUser {
  final int rank;
  final String name;
  final String avatarUrl;
  const _PodiumUser(
      {required this.rank, required this.name, required this.avatarUrl});
}

class _ListUser {
  final int rank;
  final String name;
  final String country;
  final String points;
  const _ListUser(
      {required this.rank,
      required this.name,
      required this.country,
      required this.points});
}

// ─── Public body widget used by MainShellScreen (Stats tab) ──────────────────
class LeaderboardTabBody extends StatelessWidget {
  const LeaderboardTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // _buildInternalHeader(),
            // const SizedBox(height: 20),
            _buildPodium(),
            const SizedBox(height: 24),
            _buildList(),
          ],
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _buildInternalHeader() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0x33FFFFFF),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.network(
            'https://i.pravatar.cc/100?img=10',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.person,
              color: AppColors.textWhite,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome Back', style: AppTheme.lbWelcomeLabel),
              Text('Shahinur Rahman', style: AppTheme.lbUserName),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0x1AFFFFFF),
          ),
          child: const Icon(Icons.apps_rounded,
              color: AppColors.textWhite, size: 22),
        ),
      ],
    );
  }

  Widget _buildPodium() {
    final ordered = [_podiumUsers[0], _podiumUsers[1], _podiumUsers[2]];
    final heights = [80.0, 160.0, 120.0];
    final avatarSizes = [64.0, 80.0, 64.0];
    final extraAvatarLift = [0.0, 16.0, 0.0];
    return SizedBox(
      height: 300,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 0,
            child: Container(
              width: 280,
              height: 80,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.7),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(3, (i) {
              return _PodiumColumn(
                user: ordered[i],
                pillarHeight: heights[i],
                avatarSize: avatarSizes[i],
                avatarExtraLift: extraAvatarLift[i],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return Column(
      children: _listUsers.map((u) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _LeaderboardCard(user: u),
        );
      }).toList(),
    );
  }
}

