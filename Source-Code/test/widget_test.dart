import 'package:flutter_test/flutter_test.dart';

import 'package:gearora/app.dart';

void main() {
  testWidgets('Gearora app shows login screen with mobile number', (tester) async {
    await tester.pumpWidget(const GearoraApp());

    expect(find.text('Gearora'), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Mobile Number'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
