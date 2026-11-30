import 'package:flutter_test/flutter_test.dart';
import 'package:homagama_citizen_app/main.dart';

void main() {
  testWidgets('Citizen Portal loads', (WidgetTester tester) async {
    await tester.pumpWidget(const HomagamaApp());

    expect(find.text('Citizen Portal'), findsOneWidget);
    expect(find.text('Digital Services'), findsOneWidget);
  });
}