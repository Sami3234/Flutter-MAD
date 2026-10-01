import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_id_dashboard/main.dart';

void main() {
  testWidgets('Campus dashboard smoke test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    // Verify Title & Student details are rendered on dashboard
    expect(find.text('Campus Dashboard'), findsOneWidget);
    expect(find.text('MUHAMMAD SAMIULLAH'), findsWidgets);
    expect(find.text('CIIT/FA24-BSE-080/VHR'), findsWidgets);
    expect(find.text('Quick Notes'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    // Enter a note and tap submit
    await tester.enterText(find.byType(TextField), 'Test Lab Note');
    await tester.tap(find.text('Submit'));
    await tester.pump();

    // Verify note is added to dashboard
    expect(find.text('Test Lab Note'), findsOneWidget);
    expect(find.text('Saved Notes:'), findsOneWidget);
  });
}
