import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_app/src/core/widgets/app_button.dart';

void main() {
  testWidgets('AppButton shows text and triggers onPressed', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(
            text: 'Kirish',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Kirish'), findsOneWidget);

    await tester.tap(find.byType(AppButton));
    await tester.pump();

    expect(tapped, isTrue);
  });

  testWidgets('AppButton is disabled while loading', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(
            text: 'Yuklanmoqda...',
            isLoading: true,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(AppButton));
    await tester.pump();

    expect(tapped, isFalse);
  });
}
