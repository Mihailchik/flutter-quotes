import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  final String baseUrl = 'https://zenquotes.io/api';

  Future<Quote> getRandomQuote() async {
    final response = await http.get(Uri.parse('$baseUrl/random'));
    
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return Quote.fromJson(data[0]);
    } else {
      throw Exception('Failed to load quote');
    }
  }
}