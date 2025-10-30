import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:college_notice_board/main.dart';

void main() {
  testWidgets('Home screen loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that home screen loads with correct elements
    expect(find.text('College Notice Board'), findsOneWidget);
    expect(find.text('Welcome to College Notice Board'), findsOneWidget);
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.text('Faculty Login'), findsOneWidget);
  });

  testWidgets('Navigate to student login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap the student login button
    await tester.tap(find.text('Student Login'));
    await tester.pumpAndSettle();

    // Verify we're on student login screen
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(3)); // Email, Roll Number, Password
  });

  testWidgets('Navigate to faculty login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap the faculty login button
    await tester.tap(find.text('Faculty Login'));
    await tester.pumpAndSettle();

    // Verify we're on faculty login screen
    expect(find.text('Faculty Login'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(3)); // Email, Staff ID, Password
  });

  testWidgets('Form validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Navigate to student login
    await tester.tap(find.text('Student Login'));
    await tester.pumpAndSettle();

    // Try to login without entering any data
    await tester.tap(find.text('Login'));
    await tester.pump();

    // Should show validation errors
    expect(find.text('Please enter email'), findsOneWidget);
    expect(find.text('Please enter roll number'), findsOneWidget);
    expect(find.text('Please enter password'), findsOneWidget);
  });

  testWidgets('Register screen navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap register link
    await tester.tap(find.text('Don\'t have an account? Register here'));
    await tester.pumpAndSettle();

    // Verify we're on register screen
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('I am a:'), findsOneWidget);
  });
}