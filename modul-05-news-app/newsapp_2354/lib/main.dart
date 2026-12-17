import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/api/api_service.dart';
import 'provider/news_provider.dart';
import 'ui/article_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NewsProvider(apiService: ApiService()),
      child: MaterialApp(
        home: const ArticleListPage(),
      ),
    );
  }
}
