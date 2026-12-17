import 'dart:convert';

ArticlesResult articlesResultFromJson(String str) =>
    ArticlesResult.fromJson(json.decode(str));

class ArticlesResult {
  final String status;
  final int totalResults;
  final List<Article> articles;

  ArticlesResult({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory ArticlesResult.fromJson(Map<String, dynamic> json) {
    final rawArticles = (json['articles'] as List? ?? [])
        .map((e) => Article.fromJson(e as Map<String, dynamic>))
        .where((a) =>
  a.title.isNotEmpty &&
  a.url.isNotEmpty &&
  a.urlToImage != null)
        .toList();

    return ArticlesResult(
      status: (json['status'] ?? '') as String,
      totalResults: (json['totalResults'] ?? 0) as int,
      articles: rawArticles,
    );
  }
}

class Article {
  final String title;
  final String? author;
  final String? description;
  final String url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;

  Article({
    required this.title,
    required this.url,
    this.author,
    this.description,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        title: (json['title'] ?? '') as String,
        author: json['author'] as String?,
        description: json['description'] as String?,
        url: (json['url'] ?? '') as String,
        urlToImage: json['urlToImage'] as String?,
        publishedAt: json['publishedAt'] == null
            ? null
            : DateTime.tryParse(json['publishedAt'] as String),
        content: json['content'] as String?,
      );
}
