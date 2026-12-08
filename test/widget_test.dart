
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_garage/main.dart';

void main() {
  testWidgets('Smart Garage login page opens',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SmartGarageApp());

    // Verify login elements are displayed.
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
}
