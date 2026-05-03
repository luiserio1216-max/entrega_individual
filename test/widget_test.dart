import 'package:flutter_test/flutter_test.dart';
import 'package:entrega_individual/main.dart';

void main() {
  testWidgets('App boots into HomeScreen and navigates to dice',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DiceApp());
    expect(find.text('Dice Roller'), findsOneWidget);
    expect(find.text('Tirar dado'), findsOneWidget);

    await tester.tap(find.text('Tirar dado'));
    await tester.pumpAndSettle();

    expect(find.text('Tirar'), findsOneWidget);
    expect(find.textContaining('Tiradas:'), findsOneWidget);
  });

  testWidgets('Tapping roll increments the counter', (WidgetTester tester) async {
    await tester.pumpWidget(const DiceApp());
    await tester.tap(find.text('Tirar dado'));
    await tester.pumpAndSettle();

    expect(find.text('Tiradas: 0'), findsOneWidget);

    await tester.tap(find.text('Tirar'));
    await tester.pumpAndSettle();

    expect(find.text('Tiradas: 1'), findsOneWidget);
  });
}
