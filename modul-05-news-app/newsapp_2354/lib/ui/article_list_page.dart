import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/news_provider.dart';
import '../widgets/card_article.dart';

class ArticleListPage extends StatelessWidget {
  const ArticleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News App (Provider)')),
      body: Consumer<NewsProvider>(
        builder: (context, state, _) {
          switch (state.state) {
            case ResultState.loading:
              return const Center(child: CircularProgressIndicator());
            case ResultState.noData:
              return Center(child: Text(state.message));
            case ResultState.error:
              return Center(child: Text(state.message));
            case ResultState.hasData:
              final articles = state.result!.articles;
              return ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) =>
                    CardArticle(article: articles[index]),
              );
          }
        },
      ),
    );
  }
}
