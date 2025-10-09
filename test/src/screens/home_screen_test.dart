import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen has a title and message', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Home Screen'), findsOneWidget);
  });
}
