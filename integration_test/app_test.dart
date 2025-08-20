import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flut/main.dart' as app;

void main() {
  // Ensure the integration test bindings are initialized
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End App Test', () {
    testWidgets('Tap favorite icon, verify state changes in UI',
        (WidgetTester tester) async {
      // ARRANGE: Start the app
      app.main();
      await tester.pumpAndSettle(); // Wait for UI to build and animations to finish

      // --- Test the first quote ---
      const firstQuoteIndex = 0;

      // FIND WIDGETS: Locate the icon button for the first quote using its Key
      final iconButtonFinder = find.byKey(const Key('favorite_icon_$firstQuoteIndex'));
      
      // ASSERT INITIAL STATE: Verify the icon is the 'border' version (not favorited)
      // First, get the IconButton widget, then get the Icon from its `icon` property.
      IconButton firstIconButton = tester.widget(iconButtonFinder);
      Icon firstIcon = firstIconButton.icon as Icon;
      expect(firstIcon.icon, Icons.favorite_border);
      expect(firstIcon.color, Colors.grey);
      
      // ACT: Simulate a user tap on the icon button
      await tester.tap(iconButtonFinder);
      await tester.pumpAndSettle(); // Wait for the UI to rebuild

      // ASSERT NEW STATE: Verify the icon has changed to the 'filled' version
      // We need to find the widget again after the UI rebuilds.
      firstIconButton = tester.widget(iconButtonFinder);
      firstIcon = firstIconButton.icon as Icon;
      expect(firstIcon.icon, Icons.favorite);
      expect(firstIcon.color, Colors.red);

      // ACT AGAIN: Tap it again to unfavorite it
      await tester.tap(iconButtonFinder);
      await tester.pumpAndSettle();

      // ASSERT FINAL STATE: Verify it's back to the 'border' version
      firstIconButton = tester.widget(iconButtonFinder);
      firstIcon = firstIconButton.icon as Icon;
      expect(firstIcon.icon, Icons.favorite_border);
      expect(firstIcon.color, Colors.grey);
    });
  });
}
