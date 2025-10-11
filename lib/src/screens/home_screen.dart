import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// The home screen.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authServiceSignal =
        SignalProvider.of<FlutterSignal<AuthService>>(context)!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authServiceSignal.value.logout,
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/preferences'),
          child: const Text('Go to Preferences'),
        ),
      ),
    );
  }
}
