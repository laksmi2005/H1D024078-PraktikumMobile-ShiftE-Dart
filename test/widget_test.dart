import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/main.dart';

void main() {
  testWidgets('MyApp redirects to LoginPage when not logged in and opens RegistrasiPage',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
    expect(find.text('Registrasi'), findsOneWidget);

    await tester.tap(find.text('Registrasi'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Registrasi'), findsOneWidget);
    expect(find.text('Konfirmasi Password'), findsOneWidget);
  });
}
