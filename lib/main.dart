import 'package:flutter/material.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:signals/signals.dart';

/// The authentication service.
final AuthService authService = AuthService();

void main() async {
  await authService.init();
  runApp(const MainApp());
}

/// The main application widget.
class MainApp extends StatefulWidget {
  /// Creates the main application widget.
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    super.initState();
    effect(() {
      authService.isLoggedIn.value;
      router.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
