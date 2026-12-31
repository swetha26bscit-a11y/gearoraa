import 'package:flutter_test/flutter_test.dart';

import 'package:gearora/app.dart';

void main() {
  testWidgets('Gearora app shows splash then login screen with mobile number', (tester) async {
    await tester.pumpWidget(const GearoraApp());

    // Splash screen
    expect(find.text('Gearora'), findsOneWidget);
    expect(find.text('Check Before you Go!'), findsOneWidget);

    // Move past splash timer
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    // Login screen
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Mobile Number'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
