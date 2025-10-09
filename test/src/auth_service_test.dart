import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('AuthService', () {
    late AuthService authService;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      authService = AuthService();
    });

    test('initializes with loggedOut state', () {
      expect(authService.isLoggedIn.value, isFalse);
    });

    test('init() loads logged in state from prefs', () async {
      SharedPreferences.setMockInitialValues({'isLoggedIn': true});
      final authService = AuthService();
      await authService.init();
      expect(authService.isLoggedIn.value, isTrue);
    });

    test('init() loads logged out state from prefs', () async {
      SharedPreferences.setMockInitialValues({'isLoggedIn': false});
      final authService = AuthService();
      await authService.init();
      expect(authService.isLoggedIn.value, isFalse);
    });

    test('login() sets isLoggedIn to true and persists it', () async {
      await authService.login();
      expect(authService.isLoggedIn.value, isTrue);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('isLoggedIn'), isTrue);
    });

    test('logout() sets isLoggedIn to false and persists it', () async {
      // Start by logging in
      await authService.login();
      expect(authService.isLoggedIn.value, isTrue);

      // Then log out
      await authService.logout();
      expect(authService.isLoggedIn.value, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('isLoggedIn'), isFalse);
    });
  });
}
