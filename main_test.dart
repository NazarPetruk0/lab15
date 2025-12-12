import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {

  group('FunctionCalculator tests', () {
    test('calculate(x) returns correct value', () {
      final calc = FunctionCalculator();

      expect(calc.calculate(0), -100);
      expect(calc.calculate(1), -98);
      expect(calc.calculate(10), 10*10 + 10 - 100);
      expect(calc.calculate(-5), (-5 * -5) - 5 - 100);
    });
  });

  test('App has correct title text', () {
    const testWidget = MyApp();
    final testEnv = MaterialApp(home: const MyHomePage());

    expect(
      find.text("IPZ-32: Nazar's last Flutter App"),
      findsOneWidget,
    );
  });

  test('FloatingActionButton has correct icon', () {
    const widget = MaterialApp(home: MyHomePage());
    final iconFinder = find.byIcon(Icons.camera_alt_outlined);

    expect(iconFinder, findsOneWidget);
  });

  test('Counter increments correctly', () {
    const widget = MaterialApp(home: MyHomePage());

    final tester = TestWidgetsFlutterBinding.ensureInitialized();

    testWidgets('Counter increments when FAB tapped', (WidgetTester tester) async {
      await tester.pumpWidget(widget);

      expect(find.text('Counter: 0'), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();

      expect(find.text('Counter: 1'), findsOneWidget);
    });
  });
}
