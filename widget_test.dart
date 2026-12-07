import 'package:flutter_test/flutter_test.dart';
import 'package:kudilink/main.dart';

void main() {
  testWidgets('dashboard shows the main actions', (WidgetTester tester) async {
    await tester.pumpWidget(const KudiLinkApp());

    expect(find.text('Check Balance'), findsOneWidget);
    expect(find.text('Apply for Loan'), findsOneWidget);
    expect(find.text('Make Repayment'), findsOneWidget);
    expect(find.text('Send Money'), findsOneWidget);
  });
}
