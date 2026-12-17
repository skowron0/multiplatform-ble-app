import 'package:flutter_test/flutter_test.dart';
import 'package:multiplatform_ble_app/main.dart';

void main() {
  testWidgets('button increments the counter', (tester) async {
    await tester.pumpWidget(const TestApp());
    expect(find.text('Kliknięcia: 0'), findsOneWidget);

    await tester.tap(find.text('Kliknij'));
    await tester.pump();

    expect(find.text('Kliknięcia: 1'), findsOneWidget);
  });
}
