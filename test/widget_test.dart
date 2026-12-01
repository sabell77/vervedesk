import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vervedesk/screens/home_page.dart';
import 'package:vervedesk/screens/login_page.dart';
import 'package:vervedesk/screens/new_account_page.dart';

void main() {
  testWidgets('HomePage displays branding and navigation buttons', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('VerveDesk'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('NewAccountPage validates empty fields and mismatched passwords', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(const MaterialApp(home: NewAccountPage()));

    // 1. Submit with empty fields
    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);
    expect(find.text('Please confirm your password.'), findsOneWidget);

    // 2. Submit with invalid email and mismatched passwords
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'invalid-email');
    await tester.enterText(fields.at(1), 'Verve#2026a');
    await tester.enterText(fields.at(2), 'Different#2026');

    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('LoginPage validates empty fields and email format', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    // 1. Submit with empty fields
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);

    // 2. Submit with malformed email
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'student@');
    await tester.enterText(fields.at(1), 'Verve#2026a');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Enter a valid email address.'), findsOneWidget);
  });
}