import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exemplo_controllers/calculo_media.dart';

void main() {
  testWidgets('calcula a média dos dois valores', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalculoMedia()));

    await tester.enterText(find.byType(TextField).at(0), '8');
    await tester.enterText(find.byType(TextField).at(1), '6');
    await tester.tap(find.text('Calcular'));
    await tester.pump();

    expect(find.text('Resultado : 7.0'), findsOneWidget);
  });
}
