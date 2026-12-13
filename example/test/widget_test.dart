import 'package:flutter_test/flutter_test.dart';
import 'package:uiflow/uiflow.dart';

import 'package:uiflow_example/main.dart';

void main() {
  testWidgets('Showcase renders its tabs and the widgets tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('uiflow Components Showcase'), findsOneWidget);
    expect(find.text('Widgets'), findsOneWidget);
    expect(find.text('Forms & Buttons'), findsOneWidget);
    expect(find.text('Dialogs'), findsOneWidget);

    // The first tab shows uiflow widgets.
    expect(find.byType(AppCard), findsWidgets);
    expect(find.byType(AppBadge), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('Increment Badge updates the AppBadge count', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Increment Badge'));
    await tester.pump();

    expect(find.text('6'), findsOneWidget);
  });
}
