import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/main.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/screens/home_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthService extends Mock implements AuthService {}

void main() {
  group('HomeScreen', () {
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
      authServiceSignal.value = mockAuthService;
    });

    testWidgets('has a title, a button, and a logout icon', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
      expect(find.text('Home'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.byIcon(Icons.logout), findsOneWidget);
    });

    testWidgets('Logout button calls authService.logout()', (tester) async {
      when(() => mockAuthService.logout()).thenAnswer((_) async {});
      await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
      await tester.tap(find.byIcon(Icons.logout));
      verify(() => mockAuthService.logout()).called(1);
    });
  });
}
