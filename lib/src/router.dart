import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/src/screens/home_screen.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';
import 'package:go_router_signal/src/screens/preferences_screen.dart';

// TODO(merlyn): This will be replaced with the auth service.

/// A temporary boolean to simulate the authentication state.
const bool loggedIn = false;

/// The router configuration.
final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'preferences',
          builder: (BuildContext context, GoRouterState state) {
            return const PreferencesScreen();
          },
        ),
      ],
    ),
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),
  ],
  redirect: (BuildContext context, GoRouterState state) {
    if (!loggedIn) {
      return '/login';
    }
    return null;
  },
);
