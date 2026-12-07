import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aurix_app/main.dart';

void main() {
  testWidgets('AURIX splash screen renders branding and cleans up', (tester) async {
    await tester.pumpWidget(const AurixApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('AURIX'), findsOneWidget);
    expect(find.text('Connect Beyond Limits'), findsOneWidget);
    expect(find.text('Loading Your World...'), findsOneWidget);

    // Explicitly unmount to verify the splash timer is cancelled on dispose.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
