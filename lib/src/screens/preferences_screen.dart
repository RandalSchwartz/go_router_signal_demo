import 'package:flutter/material.dart';
import 'package:go_router_signal/main.dart';

/// The preferences screen.
class PreferencesScreen extends StatelessWidget {
  /// Creates the preferences screen.
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferences'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authServiceSignal.value.logout,
          ),
        ],
      ),
      body: const Center(
        child: Text('Preferences Screen'),
      ),
    );
  }
}
