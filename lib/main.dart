import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/app.dart';
import 'app/bloc_observer.dart';
import 'app/router.dart';
import 'core/network/dio_client.dart';
import 'core/services/auth_service.dart';
import 'features/community/di/community_injector.dart';
import 'features/home_screen/di/home_injector.dart';
import 'features/leaderboard/di/leaderboard_injector.dart';
import 'features/login/di/login_injector.dart';
import 'features/map/di/map_injector.dart';
import 'features/profile/di/profile_injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  DioClient.instance.init();
  LeaderboardInjector.init();
  HomeInjector.init();
  LoginInjector.init();
  CommunityInjector.init();
  MapInjector.init();
  ProfileInjector.init();

  final loggedIn = await AuthService.isLoggedIn();
  final initialRoute = loggedIn ? AppRouter.home : AppRouter.login;

  runApp(App(initialRoute: initialRoute));
}

