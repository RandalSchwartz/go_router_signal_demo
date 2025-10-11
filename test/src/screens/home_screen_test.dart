import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/screens/home_screen.dart';
import 'package:mocktail/mocktail.dart';
import 'package:signals_flutter/signals_flutter.dart';

class MockAuthService extends Mock implements AuthService {}

void main() {
  late MockAuthService mockAuthService;

  setUp(() {
    mockAuthService = MockAuthService();
  });

  Widget buildApp() {
    return SignalProvider<FlutterSignal<AuthService>>(
      create: () => signal<AuthService>(mockAuthService),
      child: const MaterialApp(home: HomeScreen()),
    );
  }

  group('HomeScreen', () {
    testWidgets('has a title, a button, and a logout icon', (
      tester,
    ) async {
      await tester.pumpWidget(buildApp());
      expect(find.text('Home'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.byIcon(Icons.logout), findsOneWidget);
    });

    testWidgets('Logout button calls authService.logout()', (tester) async {
      when(() => mockAuthService.logout()).thenAnswer((_) async {});
      await tester.pumpWidget(buildApp());
      await tester.tap(find.byIcon(Icons.logout));
      verify(() => mockAuthService.logout()).called(1);
    });
  });
}
