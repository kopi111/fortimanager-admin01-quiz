import 'package:flutter_test/flutter_test.dart';
import 'package:fortimanager_admin01_quiz/main.dart';

void main() {
  testWidgets('App loads login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FortiManagerStudyApp());
    expect(find.text('FORTIMANAGER 7.6 ADMIN-01'), findsOneWidget);
  });
}
