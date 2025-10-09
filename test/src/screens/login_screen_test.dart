import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen has a title and message', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Login Screen'), findsOneWidget);
  });
}
