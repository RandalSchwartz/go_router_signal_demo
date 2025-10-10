import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';

void main() {
  setUp(() {
    authServiceSignal.value = AuthService();
  });

  testWidgets('LoginScreen has correct UI elements', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });

  // testWidgets('Successful login calls authService.login(success: true)',
  //     (tester) async {
  //   await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
  //
  //   await tester.enterText(find.byType(TextField).at(0), 'testuser');
  //   await tester.enterText(find.byType(TextField).at(1), 'foo');
  //   await tester.tap(find.byType(ElevatedButton));
  //   await tester.pump();
  //   await tester.pumpAndSettle();
  //
  //   expect(authServiceSignal.value.isLoggedIn.value, isTrue);
  // });

  testWidgets('Failed login shows SnackBar and does not log in',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.enterText(find.byType(TextField).at(0), 'testuser');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle(); // Use pumpAndSettle for SnackBar

    expect(authServiceSignal.value.isLoggedIn.value, isFalse);
    expect(find.text('Login failed: Incorrect password'), findsOneWidget);
  });
}
