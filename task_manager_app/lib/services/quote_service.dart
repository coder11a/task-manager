import 'dart:convert';
import 'package:http/http.dart' as http;

class Quote {
  final String content;
  final String author;

  const Quote({
    required this.content,
    required this.author,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      content: json['content'] ?? 'No quote available',
      author: json['author'] ?? 'Unknown',
    );
  }
}

class QuoteService {
  static const String _apiUrl = 'https://dummyjson.com/quotes?limit=50';
  static const List<Quote> _fallbackQuotes = [
    Quote(
      content: 'The secret of getting ahead is getting started.',
      author: 'Mark Twain',
    ),
    Quote(
      content: 'Success is the sum of small efforts, repeated day in and day out.',
      author: 'Robert Collier',
    ),
    Quote(
      content: 'It always seems impossible until it is done.',
      author: 'Nelson Mandela',
    ),
    Quote(
      content: 'Small progress is still progress.',
      author: 'Unknown',
    ),
  ];

  static Future<List<Quote>> getQuotes() async {
    try {
      final response = await http.get(Uri.parse(_apiUrl)).timeout(
        const Duration(seconds: 4),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> quotesJson = data['quotes'];
        return quotesJson.map((json) => Quote(
          content: json['quote'] ?? 'No quote available',
          author: json['author'] ?? 'Unknown',
        )).toList()..shuffle();
      } else {
        return _fallbackQuotes.toList()..shuffle();
      }
    } catch (e) {
      return _fallbackQuotes.toList()..shuffle();
    }
  }
}
