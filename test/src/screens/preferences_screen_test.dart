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

  testWidgets('PreferencesScreen has a title and a logout icon', (
    tester,
  ) async {
    router.go('/preferences');
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.byIcon(Icons.logout), findsOneWidget);
  });

  // testWidgets('Logout button calls authService.logout()', (tester) async {
  //   router.go('/preferences');
  //   await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  //   await tester.pumpAndSettle();
  //   await tester.tap(find.byIcon(Icons.logout));
  //   await tester.pumpAndSettle();
  //   expect(authServiceSignal.value.isLoggedIn.value, isFalse);
  // });
}
