import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';

void main() {
  setUp(() {
    authService.isLoggedIn.value = false;
  });

  testWidgets('LoginScreen has a title and a login button', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
      findsOneWidget,
    );
    expect(find.byType(ElevatedButton), findsOneWidget);
  });

  // testWidgets('Login button calls authService.login()', (tester) async {
  //   await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
  //   await tester.tap(find.byType(ElevatedButton));
  //   await tester.pumpAndSettle();
  //   expect(authService.isLoggedIn.value, isTrue);
  // });
}
