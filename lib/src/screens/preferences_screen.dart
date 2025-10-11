import 'package:flutter/material.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// The preferences screen.
class PreferencesScreen extends StatelessWidget {
  /// Creates the preferences screen.
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      final authService =
          SignalProvider.of<FlutterSignal<AuthService>>(context)!.value;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Preferences'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: authService.logout,
            ),
          ],
        ),
        body: const Center(
          child: Text('Preferences Screen'),
        ),
      );
    });
  }
}
