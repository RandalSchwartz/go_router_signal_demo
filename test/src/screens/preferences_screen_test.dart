import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_signal/src/screens/preferences_screen.dart';

void main() {
  testWidgets('PreferencesScreen has a title and message', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: PreferencesScreen()));
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Preferences Screen'), findsOneWidget);
  });
}
