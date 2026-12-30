import 'package:flutter_test/flutter_test.dart';
import 'package:student_digital_id/main.dart';

void main() {
  testWidgets('Student Digital ID renders', (WidgetTester tester) async {
    await tester.pumpWidget(const StudentDigitalIdApp());
    expect(find.text('Student Digital ID'), findsOneWidget);
  });
}
