import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_quote.dart';

class AnimeQuoteService {
  final String baseUrl = 'https://api.animechan.io/v1';

  Future<AnimeQuote> getRandomQuote() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/quotes/random'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        // Проверяем статус ответа
        if (data['status'] == 'success') {
          return AnimeQuote.fromJson(data);
        } else {
          throw Exception('API returned error status: ${data['status']}');
        }
      } else {
        throw Exception('HTTP Error: ${response.statusCode} - ${response.reasonPhrase}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || 
          e.toString().contains('TimeoutException') ||
          e.toString().contains('HandshakeException')) {
        throw Exception('Ошибка сети: Проверьте подключение к интернету');
      } else if (e.toString().contains('FormatException')) {
        throw Exception('Ошибка формата данных от сервера');
      } else {
        throw Exception('Ошибка получения цитаты: ${e.toString()}');
      }
    }
  }
}