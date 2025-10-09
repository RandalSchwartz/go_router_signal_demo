import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/router.dart';

void main() {
  testWidgets('Router redirects to /login when not logged in', (tester) async {
    authService.isLoggedIn.value = false;
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    expect(find.text('Login Screen'), findsOneWidget);
  });

  testWidgets('Router allows access to / when logged in', (tester) async {
    authService.isLoggedIn.value = true;
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    expect(find.text('Home Screen'), findsOneWidget);
  });

  testWidgets('Router redirects to / when logged in and accessing /login',
      (tester) async {
    authService.isLoggedIn.value = true;
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.go('/login');
    await tester.pumpAndSettle();
    expect(find.text('Home Screen'), findsOneWidget);
  });
}
