import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/screens/home_screen.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';
import 'package:go_router_signal/src/screens/preferences_screen.dart';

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
    final loggedIn = authServiceSignal.value.isLoggedIn.value;
    final loggingIn = state.matchedLocation == '/login';

    if (!loggedIn) {
      return loggingIn ? null : '/login';
    }

    if (loggingIn) {
      return '/';
    }

    return null;
  },
);
