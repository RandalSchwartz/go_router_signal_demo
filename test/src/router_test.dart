import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/router.dart';

void main() {
  testWidgets('Router redirects to /login when not logged in', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    expect(find.text('Login Screen'), findsOneWidget);
  });
}
