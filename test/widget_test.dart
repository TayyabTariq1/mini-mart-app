// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

//import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_mart/main.dart';

void main() {
  testWidgets('SplashScreen displays correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const  MiniMartApp());

    // Trigger a frame
    await tester.pump();

    // Check if SplashScreen text is present
    expect(find.text('UP TO 50% OFF'), findsOneWidget);
    expect(find.text('BIG SALE'), findsOneWidget);
  });
}