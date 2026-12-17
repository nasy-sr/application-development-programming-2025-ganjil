import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/article.dart';

class ApiService {
  static const String _baseUrl = 'https://newsapi.org/v2/';
  static const String _apiKey = 'YOUR_NEWS_API_KEY'; // pastikan bener
  static const String _country = 'us';
  static const String _category = 'business';

  Future<ArticlesResult> topHeadlines() async {
    final url =
        '${_baseUrl}top-headlines?country=$_country&category=$_category&apiKey=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return ArticlesResult.fromJson(json.decode(response.body));
    } else {
      // ðŸ”¥ ini bikin kamu tau masalahnya apa (401/429/dll)
      throw Exception(
        'HTTP ${response.statusCode}: ${response.body}',
      );
    }
  }
}
