import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals/signals.dart';

/// A service to manage authentication state.
class AuthService {
  /// A signal that holds the current authentication state.
  final Signal<bool> isLoggedIn = signal(false);

  static const _loggedInKey = 'isLoggedIn';

  /// Initializes the service by loading the last known authentication state.
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool(_loggedInKey) ?? false;
  }

  /// Logs the user in.
  Future<void> login() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    isLoggedIn.value = true;
  }

  /// Logs the user out.
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
    isLoggedIn.value = false;
  }
}
