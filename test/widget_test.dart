import 'package:flutter_test/flutter_test.dart';

import 'package:campus_explorer_app/main.dart';

void main() {
  testWidgets('Campus Explorer app loads login page first', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusExplorerApp());
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsWidgets);
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.text('No account? Register now'), findsOneWidget);
  });
}
