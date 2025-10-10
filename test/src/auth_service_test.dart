import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('AuthService', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      authServiceSignal.value = AuthService();
    });

    test('initializes with loggedOut state', () {
      expect(authServiceSignal.value.isLoggedIn.value, isFalse);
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

    test(
      'login(success: true) sets isLoggedIn to true and persists it',
      () async {
        final result = await authServiceSignal.value.login(success: true);
        expect(result, isTrue);
        expect(authServiceSignal.value.isLoggedIn.value, isTrue);
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool('isLoggedIn'), isTrue);
      },
    );

    test(
      'login(success: false) returns false and does not change state',
      () async {
        final result = await authServiceSignal.value.login(success: false);
        expect(result, isFalse);
        expect(authServiceSignal.value.isLoggedIn.value, isFalse);
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool('isLoggedIn'), isNull);
      },
    );

    test('logout() sets isLoggedIn to false and persists it', () async {
      // Start by logging in
      await authServiceSignal.value.login(success: true);
      expect(authServiceSignal.value.isLoggedIn.value, isTrue);

      // Then log out
      await authServiceSignal.value.logout();
      expect(authServiceSignal.value.isLoggedIn.value, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('isLoggedIn'), isFalse);
    });

    // test('auto-logout timer works correctly', () async {
    //   await fakeAsync((async) async {
    //     await authService.login(success: true);
    //     async.flushMicrotasks();
    //     expect(authService.isLoggedIn.value, isTrue);
    //
    //     // Forward time by 4 minutes and 59 seconds
    //     async
    //       ..elapse(const Duration(minutes: 4, seconds: 59))
    //       ..flushMicrotasks();
    //     expect(
    //       authService.isLoggedIn.value,
    //       isTrue,
    //       reason: 'Should still be logged in',
    //     );
    //
    //     // Forward time by 1 more second to trigger the timer
    //     async
    //       ..elapse(const Duration(seconds: 1))
    //       ..flushMicrotasks();
    //     expect(
    //       authService.isLoggedIn.value,
    //       isFalse,
    //       reason: 'Should have been logged out',
    //     );
    //   });
    // });
    //
    // test('manual logout cancels the auto-logout timer', () async {
    //   await fakeAsync((async) async {
    //     await authService.login(success: true);
    //     async.flushMicrotasks();
    //     expect(authService.isLoggedIn.value, isTrue);
    //
    //     await authService.logout();
    //     async.flushMicrotasks();
    //     expect(authService.isLoggedIn.value, isFalse);
    //
    //     // Forward time past the 5-minute mark
    //     async
    //       ..elapse(const Duration(minutes: 6))
    //       ..flushMicrotasks();
    //     // If the timer hadn't been cancelled, it would have tried to
    //     // call logout() again, which might cause issues. This test ensures
    //     // that doesn't happen by verifying the state remains logged out.
    //     expect(authService.isLoggedIn.value, isFalse);
    //   });
    // });
    //
    // test('init() starts the timer if user was already logged in', () async {
    //   await fakeAsync((async) async {
    //     SharedPreferences.setMockInitialValues({'isLoggedIn': true});
    //     final authService = AuthService();
    //     await authService.init();
    //     async
    //       ..flushMicrotasks()
    //       ..elapse(const Duration(minutes: 5))
    //       ..flushMicrotasks();
    //     expect(
    //       authService.isLoggedIn.value,
    //       isFalse,
    //       reason: 'Should have been logged out after init',
    //     );
    //   });
    // });
  });
}
