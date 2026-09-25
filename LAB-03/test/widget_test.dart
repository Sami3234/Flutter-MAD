import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:digital_tasbeeh/main.dart';

void main() {
  testWidgets('Digital Tasbeeh shows dhikr options', (WidgetTester tester) async {
    await tester.pumpWidget(const DigitalTasbeehApp());

    expect(find.text('Digital Tasbeeh'), findsOneWidget);
    expect(find.text('SubhanAllah'), findsOneWidget);
    expect(find.text('Alhamdulillah'), findsOneWidget);
    expect(find.text('Allahu Akbar'), findsOneWidget);

    await tester.tap(find.text('SubhanAllah'));
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);
    expect(find.text('of 33'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
