import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../config/injection.dart';
import '../utils/auth_guard.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/',
      name: 'home',
      redirect: (context, state) async {
        final isAuthenticated = await AuthGuard.isAuthenticated();
        if (!isAuthenticated) {
          return '/login';
        }
        return null;
      },
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/dashboard',
      name: 'dashboard',
      redirect: (context, state) async {
        final isAuthenticated = await AuthGuard.isAuthenticated();
        if (!isAuthenticated) {
          return '/login';
        }
        return null;
      },
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      redirect: (context, state) async {
        final isAuthenticated = await AuthGuard.isAuthenticated();
        if (!isAuthenticated) {
          return '/login';
        }
        return null;
      },
      builder: (context, state) => const ProfilePage(),
    ),
  ],
);

