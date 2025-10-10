import 'package:flutter/material.dart';
import 'package:go_router_signal/main.dart';

/// The login screen.
class LoginScreen extends StatelessWidget {
  /// Creates the login screen.
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: authService.login,
          child: const Text('Login'),
        ),
      ),
    );
  }
}
