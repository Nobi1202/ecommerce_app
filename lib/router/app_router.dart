import 'package:ecommerce_app/router/route_name.dart';
import 'package:ecommerce_app/screens/create_account/create_account_screen.dart';
import 'package:ecommerce_app/screens/dashboard/dashboard_screen.dart';
import 'package:ecommerce_app/screens/setting/setting_screen.dart';
import 'package:ecommerce_app/screens/sign_in/sign_in_screen.dart';
import 'package:ecommerce_app/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RouteName.splash,
    routes: [
      GoRoute(
        path: RouteName.splash,
        name: RouteName.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteName.signIn,
        name: RouteName.signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: RouteName.createAccount,
        name: RouteName.createAccount,
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: RouteName.dashboard,
        name: RouteName.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RouteName.settings,
        name: RouteName.settings,
        builder: (context, state) => const SettingScreen(),
      ),
    ],
  );
}
