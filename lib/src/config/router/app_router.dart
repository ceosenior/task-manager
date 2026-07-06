import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login/screen/login_screen.dart';
import '../../features/auth/presentation/signup/screen/signup_screen.dart';
import '../../features/main/main_screen.dart';
import 'app_routes.dart';
import 'go_router_refresh_stream.dart';

class AppRouter {
  static final AppRouter instance = AppRouter._internal();
  AppRouter._internal();

  final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  late final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: FirebaseAuth.instance.currentUser != null
        ? AppRoutes.instance.home
        : AppRoutes.instance.login,
    refreshListenable: GoRouterRefreshStream(
      FirebaseAuth.instance.authStateChanges(),
    ),
    redirect: _redirect,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.instance.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.instance.register,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.instance.home,
        builder: (context, state) => const MainScreen(),
      ),
    ],
  );

  static String? _redirect(BuildContext context, GoRouterState state) {
    final user = FirebaseAuth.instance.currentUser;
    final location = state.matchedLocation;
    final isAuthRoute =
        location == AppRoutes.instance.login ||
        location == AppRoutes.instance.register;

    if (user == null) {
      return isAuthRoute ? null : AppRoutes.instance.login;
    }

    if (isAuthRoute) {
      return AppRoutes.instance.home;
    }

    return null;
  }
}
