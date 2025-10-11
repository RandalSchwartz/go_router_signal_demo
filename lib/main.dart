import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:signals_flutter/signals_flutter.dart';

void main() async {
  final authService = AuthService();
  await authService.init();

  final router = createRouter(authService);

  effect(() {
    authService.isLoggedIn.value;
    router.refresh();
  });

  runApp(
    SignalProvider(
      create: () => signal(authService),
      child: MainApp(router: router),
    ),
  );
}

/// The main application widget.
class MainApp extends StatelessWidget {
  /// Creates the main application widget.
  const MainApp({required this.router, super.key});

  /// The router for the application.
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
