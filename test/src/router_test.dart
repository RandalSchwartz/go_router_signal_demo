import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:signals/signals.dart';

void main() {
  group('Router', () {
    setUpAll(() {
      effect(() {
        authServiceSignal.value.isLoggedIn.value;
        router.refresh();
      });
    });

    testWidgets('redirects to /login when not logged in', (tester) async {
      authServiceSignal.value.isLoggedIn.value = false;
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
        findsOneWidget,
      );
    });

    testWidgets('allows access to / when logged in', (tester) async {
      authServiceSignal.value.isLoggedIn.value = true;
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
        findsOneWidget,
      );
    });

    testWidgets('redirects to / when logged in and accessing /login', (
      tester,
    ) async {
      authServiceSignal.value.isLoggedIn.value = true;
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      router.go('/login');
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
        findsOneWidget,
      );
    });
  });
}
