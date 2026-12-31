import 'package:flutter_test/flutter_test.dart';

import 'package:gearora/app.dart';

void main() {
  testWidgets('Gearora home page renders categories', (tester) async {
    await tester.pumpWidget(const GearoraApp());

    expect(find.text('Gearora'), findsOneWidget);
    expect(find.text('Sports Categories'), findsOneWidget);
    expect(find.text('Cricket'), findsOneWidget);
    expect(find.text('Football'), findsOneWidget);
    expect(find.text('Badminton'), findsOneWidget);
    expect(find.text('Basketball'), findsOneWidget);
    expect(find.text('Gym'), findsOneWidget);
    expect(find.text('View All Stock'), findsOneWidget);
  });
}
