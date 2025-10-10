import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';

void main() {
  setUp(() {
    authService.isLoggedIn.value = false;
  });

  testWidgets('LoginScreen has a title and two login buttons', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
      findsOneWidget,
    );
    expect(find.byType(ElevatedButton), findsNWidgets(2));
  });

  // testWidgets('Login button calls authService.login(success: true)',
  //     (tester) async {
  //   await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
  //   await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
  //   await tester.pump();
  //   await tester.pumpAndSettle();
  //   expect(authService.isLoggedIn.value, isTrue);
  // });

  testWidgets('Bad Login button calls authService.login(success: false)', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Bad Login'));
    await tester.pump(); // Allow time for the SnackBar to appear.
    expect(authService.isLoggedIn.value, isFalse);
    expect(find.text('Login failed'), findsOneWidget);
  });
}
