import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthService extends Mock implements AuthService {}

void main() {
  group('LoginScreen', () {
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
      authServiceSignal.value = mockAuthService;
    });

    testWidgets('has correct UI elements', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
        findsOneWidget,
      );
      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    });

    testWidgets('Successful login calls authService.login(success: true)', (
      tester,
    ) async {
      when(
        () => mockAuthService.login(success: true),
      ).thenAnswer((_) async => true);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      await tester.enterText(find.byType(TextField).at(0), 'testuser');
      await tester.enterText(find.byType(TextField).at(1), 'foo');
      await tester.tap(find.byType(ElevatedButton));

      verify(() => mockAuthService.login(success: true)).called(1);
    });

    testWidgets('Failed login shows SnackBar and does not log in', (
      tester,
    ) async {
      when(
        () => mockAuthService.login(success: false),
      ).thenAnswer((_) async => false);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      await tester.enterText(find.byType(TextField).at(0), 'testuser');
      await tester.enterText(find.byType(TextField).at(1), 'wrong');
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump(); // Allow time for the SnackBar to appear.

      verify(() => mockAuthService.login(success: false)).called(1);
      expect(find.text('Login failed: Incorrect password'), findsOneWidget);
    });
  });
}
