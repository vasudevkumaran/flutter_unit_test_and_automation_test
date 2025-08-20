import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/quote_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => QuoteProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Favorite Quotes',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const QuoteListScreen(),
    );
  }
}

class QuoteListScreen extends StatelessWidget {
  const QuoteListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the provider
    final quoteProvider = Provider.of<QuoteProvider>(context);
    final quotes = quoteProvider.quotes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Quotes'),
      ),
      body: ListView.builder(
        itemCount: quotes.length,
        itemBuilder: (context, index) {
          final quote = quotes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              // Use a Key to easily find this widget in tests
              key: Key('quote_card_$index'),
              title: Text(quote.text),
              subtitle: Text('- ${quote.author}'),
              trailing: IconButton(
                // Use a Key to find the icon button
                key: Key('favorite_icon_$index'),
                icon: Icon(
                  quote.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: quote.isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  // Call the provider's method to toggle the state
                  quoteProvider.toggleFavorite(index);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}