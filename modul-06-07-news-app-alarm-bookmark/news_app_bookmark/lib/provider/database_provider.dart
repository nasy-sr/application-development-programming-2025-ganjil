import 'package:flutter/foundation.dart';

import '/data/db/database_helper.dart';
import '/data/model/article.dart';
import '/utils/result_state.dart';

class DatabaseProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;

  DatabaseProvider({required this.databaseHelper}) {
    _state = ResultState.loading;
    _message = '';
    _bookmarks = [];

    _getBookmarks();
  }

  late ResultState _state;
  ResultState get state => _state;

  late String _message;
  String get message => _message;

  late List<Article> _bookmarks;
  List<Article> get bookmarks => _bookmarks;

  Future<void> _getBookmarks() async {
    try {
      _state = ResultState.loading;
      notifyListeners();

      final result = await databaseHelper.getBookmarks();
      _bookmarks = result;

      if (_bookmarks.isNotEmpty) {
        _state = ResultState.hasData;
        _message = '';
      } else {
        _state = ResultState.noData;
        _message = 'Empty Data';
      }
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      _bookmarks = [];
    }

    notifyListeners();
  }

  Future<void> addBookmark(Article article) async {
    try {
      await databaseHelper.insertBookmark(article);
      await _getBookmarks();
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      notifyListeners();
    }
  }

  Future<bool> isBookmarked(String url) async {
    final bookmarkedArticle = await databaseHelper.getBookmarkByUrl(url);
    return bookmarkedArticle.isNotEmpty;
  }

  Future<void> removeBookmark(String url) async {
    try {
      await databaseHelper.removeBookmark(url);
      await _getBookmarks();
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      notifyListeners();
    }
  }

  Future<void> refreshBookmarks() async => _getBookmarks();
}
