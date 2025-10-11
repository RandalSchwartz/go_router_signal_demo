import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_signal/src/auth_service.dart';
import 'package:go_router_signal/src/router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:signals_flutter/signals_flutter.dart';

class MockAuthService extends Mock implements AuthService {
  @override
  final Signal<bool> isLoggedIn = signal(false);
}

void main() {
  late MockAuthService mockAuthService;
  late GoRouter router;

  setUp(() {
    mockAuthService = MockAuthService();
    router = createRouter(mockAuthService);
  });

  group('Router', () {
    testWidgets('redirects to /login when not logged in', (tester) async {
      mockAuthService.isLoggedIn.value = false;
      await tester.pumpWidget(
        SignalProvider<FlutterSignal<AuthService>>(
          create: () => signal(mockAuthService),
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Login')),
        findsOneWidget,
      );
    });

    testWidgets('allows access to / when logged in', (tester) async {
      mockAuthService.isLoggedIn.value = true;
      await tester.pumpWidget(
        SignalProvider<FlutterSignal<AuthService>>(
          create: () => signal(mockAuthService),
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
        findsOneWidget,
      );
    });

    testWidgets('redirects to / when logged in and accessing /login', (
      tester,
    ) async {
      mockAuthService.isLoggedIn.value = true;
      await tester.pumpWidget(
        SignalProvider<FlutterSignal<AuthService>>(
          create: () => signal(mockAuthService),
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      router.go('/login');
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
        findsOneWidget,
      );
    });
  });
}
