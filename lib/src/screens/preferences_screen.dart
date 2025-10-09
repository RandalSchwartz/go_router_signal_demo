import 'package:flutter/material.dart';

/// The preferences screen.
class PreferencesScreen extends StatelessWidget {
  /// Creates the preferences screen.
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferences'),
      ),
      body: const Center(
        child: Text('Preferences Screen'),
      ),
    );
  }
}
