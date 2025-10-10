import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals/signals.dart';

/// A service to manage authentication state.
class AuthService {
  /// A signal that holds the current authentication state.
  final Signal<bool> isLoggedIn = signal(false);

  Timer? _authTimer;

  static const _loggedInKey = 'isLoggedIn';

  /// Initializes the service by loading the last known authentication state.
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool(_loggedInKey) ?? false;
    if (isLoggedIn.value) {
      _startLogoutTimer();
    }
  }

  /// Logs the user in, starting a 10-second auto-logout timer.
  Future<bool> login({required bool success}) async {
    if (!success) {
      return false;
    }
    _authTimer?.cancel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    isLoggedIn.value = true;
    _startLogoutTimer();
    return true;
  }

  /// Logs the user out and cancels the auto-logout timer.
  Future<void> logout() async {
    _authTimer?.cancel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
    isLoggedIn.value = false;
  }

  void _startLogoutTimer() {
    _authTimer?.cancel();
    _authTimer = Timer(const Duration(seconds: 10), logout);
  }
}
