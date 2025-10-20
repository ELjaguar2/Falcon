
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/article.dart';

class ViadexService {
  final String apiUrl = 'http://api.viadex.fr/link';
  final String token = 'c4e1f0c7c55a4bd8b2eac922a08f9015e61de4cb2e17a7414c7c7346cdaef842';

  Future<void> saveArticle(Article article) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'date': DateTime.now().toIso8601String().substring(0, 10),
        'link': article.url,
        'tags': ['Technologie & Innovation', 'Transformation Digitale'],
        'titre': article.title,
        'token': token,
        'resume': article.description,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to save article');
    }
  }
}
