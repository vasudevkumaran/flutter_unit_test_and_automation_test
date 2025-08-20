// This class holds the business logic for managing quotes.
// THIS IS THE "UNIT" WE WILL TEST.

import 'package:flutter/material.dart';
import '../models/quote.dart';

class QuoteProvider with ChangeNotifier {
  final List<Quote> _quotes = [
    Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
    Quote(text: "Strive not to be a success, but rather to be of value.", author: "Albert Einstein"),
    Quote(text: "The mind is everything. What you think you become.", author: "Buddha"),
  ];

  List<Quote> get quotes => _quotes;

  // The core logic to test: toggling a favorite status.
  void toggleFavorite(int index) {
    if (index >= 0 && index < _quotes.length) {
      _quotes[index].isFavorite = !_quotes[index].isFavorite;
      notifyListeners(); // Notify widgets to rebuild
    }
  }
}