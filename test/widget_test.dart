import 'package:flutter_test/flutter_test.dart';
import 'package:unfold/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that NavigationMenu builds with Feed tab
    expect(find.text('Feed'), findsWidgets);
  });
}
