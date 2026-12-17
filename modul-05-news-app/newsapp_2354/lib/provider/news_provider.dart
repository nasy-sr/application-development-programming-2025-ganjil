import 'package:flutter/foundation.dart';
import '../data/api/api_service.dart';
import '../data/model/article.dart';

enum ResultState { loading, noData, hasData, error }

class NewsProvider extends ChangeNotifier {
  final ApiService apiService;

  NewsProvider({required this.apiService}) {
    fetchAllArticles();
  }

  ResultState _state = ResultState.loading;
  ResultState get state => _state;

  String _message = '';
  String get message => _message;

  ArticlesResult? _result;
  ArticlesResult? get result => _result;

  Future<void> fetchAllArticles() async {
    try {
      _state = ResultState.loading;
      notifyListeners();

      final articles = await apiService.topHeadlines();

      // ✅ DEBUG LOG (lihat di Debug Console)
      debugPrint('STATUS: ${articles.status}');
      debugPrint('TOTAL RESULTS: ${articles.totalResults}');
      debugPrint('LIST LENGTH: ${articles.articles.length}');


      if (articles.articles.isEmpty) {
        _state = ResultState.noData;
        _message = 'No data';
      } else {
        _state = ResultState.hasData;
        _result = articles;
      }
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      debugPrint(_message);
    }

    notifyListeners();
  }
}
