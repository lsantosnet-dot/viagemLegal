import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viagem_legal/widgets/primary_button.dart';

void main() {
  testWidgets('PrimaryButton renders its label and responds to taps',
      (WidgetTester tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            label: 'Começar viagem',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Começar viagem'), findsOneWidget);

    await tester.tap(find.text('Começar viagem'));
    await tester.pump();

    expect(tapped, isTrue);
  });
}
