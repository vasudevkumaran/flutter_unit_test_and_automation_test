import 'package:flut/providers/quote_provider.dart'; // your app lib/providers folder path
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Group related tests together
  group('QuoteProvider Unit Tests', () {

    // Test case 1: Verify the initial state
    test('Initial list of quotes should not be empty', () {
      // ARRANGE: Create an instance of the class we are testing
      final provider = QuoteProvider();

      // ACT & ASSERT: Check if the quotes list is not empty
      expect(provider.quotes, isNotEmpty);
      expect(provider.quotes.length, 3);
    });

    // Test case 2: Verify the toggleFavorite logic
    test('Toggling a favorite should change its isFavorite status', () {
      // ARRANGE
      final provider = QuoteProvider();
      const quoteIndex = 0; // We'll test the first quote

      // ASSERT: Check the initial state (should be false)
      expect(provider.quotes[quoteIndex].isFavorite, isFalse);

      // ACT: Call the method we want to test
      provider.toggleFavorite(quoteIndex);

      // ASSERT: Check the new state (should be true)
      expect(provider.quotes[quoteIndex].isFavorite, isTrue);

      // ACT AGAIN: Toggle it back
      provider.toggleFavorite(quoteIndex);

      // ASSERT: Check the final state (should be false again)
      expect(provider.quotes[quoteIndex].isFavorite, isFalse);
    });

     // Test case 3: Ensure toggling one quote doesn't affect others
    test('Toggling a favorite should not affect other quotes', () {
      // ARRANGE
      final provider = QuoteProvider();
      const quoteIndexToToggle = 1;
      const otherQuoteIndex = 2;

      // ASSERT: Check initial states
      expect(provider.quotes[quoteIndexToToggle].isFavorite, isFalse);
      expect(provider.quotes[otherQuoteIndex].isFavorite, isFalse);

      // ACT
      provider.toggleFavorite(quoteIndexToToggle);

      // ASSERT: Check that the correct quote changed and the other did not
      expect(provider.quotes[quoteIndexToToggle].isFavorite, isTrue);
      expect(provider.quotes[otherQuoteIndex].isFavorite, isFalse);
    });
  });
}