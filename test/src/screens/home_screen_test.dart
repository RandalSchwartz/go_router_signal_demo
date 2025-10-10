import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';

void main() {
  setUp(() {
    authServiceSignal.value = AuthService();
    authServiceSignal.value.isLoggedIn.value = true;
  });

  testWidgets('HomeScreen has a title, a button, and a logout icon', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.byIcon(Icons.logout), findsOneWidget);
  });

  testWidgets('Go to Preferences button navigates to the preferences screen', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.text('Preferences Screen'), findsOneWidget);
  });

  // testWidgets('Logout button calls authService.logout()', (tester) async {
  //   await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  //   await tester.pumpAndSettle();
  //   await tester.tap(find.byIcon(Icons.logout));
  //   await tester.pumpAndSettle();
  //   expect(authServiceSignal.value.isLoggedIn.value, isFalse);
  // });
}
