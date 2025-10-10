import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals/signals.dart';

/// A service to manage authentication state.
class AuthService {
  /// A signal that holds the current authentication state.
  final Signal<bool> isLoggedIn = signal(false);
  late final SharedPreferencesWithCache _prefs;

  Timer? _authTimer;

  static const _loggedInKey = 'isLoggedIn';

  /// Initializes the service by loading the last known authentication state.
  Future<void> init() async {
    _prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: <String>{_loggedInKey},
      ),
    );
    isLoggedIn.value = _prefs.getBool(_loggedInKey) ?? false;
    if (isLoggedIn.value) {
      _startLogoutTimer();
    }
  }

  /// Logs the user in, starting a 5-minute auto-logout timer.
  Future<bool> login({required bool success}) async {
    if (!success) {
      return false;
    }
    _authTimer?.cancel();
    await _prefs.setBool(_loggedInKey, true);
    isLoggedIn.value = true;
    _startLogoutTimer();
    return true;
  }

  /// Logs the user out and cancels the auto-logout timer.
  Future<void> logout() async {
    _authTimer?.cancel();
    await _prefs.setBool(_loggedInKey, false);
    isLoggedIn.value = false;
  }

  void _startLogoutTimer() {
    _authTimer?.cancel();
    _authTimer = Timer(const Duration(minutes: 5), logout);
  }
}
