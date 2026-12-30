import 'package:flutter_test/flutter_test.dart';
import 'package:notes_task_manager/main.dart';

void main() {
  testWidgets('Notes & Task Manager renders', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesTaskManagerApp());
    expect(find.text('Notes & Task Manager'), findsOneWidget);
  });
}
