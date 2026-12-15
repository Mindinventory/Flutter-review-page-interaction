import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:review/ArcChooser.dart';
import 'package:review/main.dart';

void main() {
  testWidgets('Review page renders question, arc chooser and submit button',
      (WidgetTester tester) async {
    // Phone-sized portrait surface (iPhone 15/16/17 logical size).
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MyApp());
    await tester.pump();

    expect(find.text('How was your experience with us?'), findsOneWidget);
    expect(find.byType(ArcChooser), findsOneWidget);
    expect(find.text('SUBMIT'), findsOneWidget);
  });
}
