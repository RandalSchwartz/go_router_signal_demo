import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// The authentication service.
// ignore: specify_nonobvious_property_types
final authServiceSignal = signal(AuthService());

void main() async {
  final authService = authServiceSignal.value;
  await authService.init();

  final router = createRouter(authService);

  effect(() {
    authService.isLoggedIn.value;
    router.refresh();
  });

  runApp(
    SignalProvider(
      create: () => authServiceSignal,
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
