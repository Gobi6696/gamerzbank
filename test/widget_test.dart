import 'package:flutter_test/flutter_test.dart';
import 'package:gamerzbank/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GamerzBankApp());
    expect(find.byType(GamerzBankApp), findsOneWidget);
  });
}
