import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_shalivskyi/main.dart';

void main() {
  testWidgets('Counter screen opens', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Поточне значення'), findsOneWidget);
    expect(find.text('Скинути'), findsOneWidget);
  });

  testWidgets('History screen opens', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Переглянути історію'));
    await tester.pumpAndSettle();

    expect(find.text('Історія змін'), findsOneWidget);
    expect(find.text('Історія порожня'), findsOneWidget);
  });
}