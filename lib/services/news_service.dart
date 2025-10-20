
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/article.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewsService {
  static const String _apiKey = 'da79d2bec59e43dca72104df6d93927f';
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';
  static const String _cacheKey = 'cached_articles';
  static const Duration _cacheDuration = Duration(hours: 1);

  Future<List<Article>> fetchArticles() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedData = prefs.getString(_cacheKey);
    final lastFetchTime = prefs.getInt('last_fetch_time') ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    if (cachedData != null && (now - lastFetchTime < _cacheDuration.inMilliseconds)) {
      try {
        final List<dynamic> jsonList = jsonDecode(cachedData);
        return jsonList.map((json) => Article.fromJson(json)).toList();
      } catch (e) {
        // Fallback to fetching from network if cache is corrupt
      }
    }

    final response = await http.get(Uri.parse('$_baseUrl?category=technology&language=en&apiKey=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final List<dynamic> articlesJson = jsonResponse['articles'];
      final List<Article> articles = articlesJson.map((json) => Article.fromJson(json)).toList();

      await prefs.setString(_cacheKey, jsonEncode(articlesJson));
      await prefs.setInt('last_fetch_time', now);

      return articles;
    } else {
      // Attempt to load from cache on failure
      if (cachedData != null) {
        final List<dynamic> jsonList = jsonDecode(cachedData);
        return jsonList.map((json) => Article.fromJson(json)).toList();
      }
      throw Exception('Failed to load articles from network and no valid cache.');
    }
  }
}
