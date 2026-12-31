import 'package:flutter_test/flutter_test.dart';

import 'package:gearora/app.dart';

void main() {
  testWidgets('Gearora app renders home screen', (tester) async {
    await tester.pumpWidget(const GearoraApp());

    expect(find.text('Gearora'), findsOneWidget);
    expect(find.text('Sports Equipment Stock Checker'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
  });
}
