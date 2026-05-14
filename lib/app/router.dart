import 'package:flutter/material.dart';

import '../app/main_shell.dart';
import '../features/community/presentation/screens/community_screen.dart';
import '../features/leaderboard/presentation/screens/leaderboard_screen.dart';
import '../features/login/presentation/screens/login_screen.dart';
import '../features/map/presentation/screens/map_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';

class AppRouter {
  AppRouter._();

  static const String login = '/login';
  static const String home = '/';
  static const String leaderboard = '/leaderboard';
  static const String community = '/community';
  static const String map = '/map';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MainShellScreen());
      case leaderboard:
        return MaterialPageRoute(builder: (_) => const LeaderboardScreen());
      case community:
        return MaterialPageRoute(builder: (_) => const CommunityScreen());
      case map:
        return MaterialPageRoute(builder: (_) => const MapScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
