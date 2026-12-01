import 'package:assignment_1/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const AssignmentApp());
    await tester.pumpAndSettle();
  }

  testWidgets('starts on the Home page with an image and a button',
      (WidgetTester tester) async {
    await pumpApp(tester);

    expect(find.text('Go to About'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Home navigates to About', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Go to About'));
    await tester.pumpAndSettle();

    expect(find.text('Go to Contact'), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'About'), findsOneWidget);
  });

  testWidgets('About navigates to Contact and back to Home',
      (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Go to About'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Go to Contact'));
    await tester.pumpAndSettle();

    expect(find.text('Back to Home'), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'Contact'), findsOneWidget);

    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();

    expect(find.text('Go to About'), findsOneWidget);
  });

  testWidgets('bottom bar switches between pages',
      (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.info_outline).last);
    await tester.pumpAndSettle();
    expect(find.text('Go to Contact'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.mail_outline).last);
    await tester.pumpAndSettle();
    expect(find.text('Back to Home'), findsOneWidget);
  });
}
