import 'package:flutter/material.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:signals/signals.dart';

/// The authentication service.
final Signal<AuthService> authServiceSignal = signal(AuthService());

void main() async {
  await authServiceSignal.value.init();
  effect(() {
    authServiceSignal.value.isLoggedIn.value;
    router.refresh();
  });
  runApp(const MainApp());
}

/// The main application widget.
class MainApp extends StatelessWidget {
  /// Creates the main application widget.
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
