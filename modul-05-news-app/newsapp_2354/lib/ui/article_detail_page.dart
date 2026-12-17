import 'package:flutter/material.dart';
import '../data/model/article.dart';

class ArticleDetailPage extends StatelessWidget {
  final Article article;
  const ArticleDetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final published = article.publishedAt?.toLocal().toString() ?? '-';

    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: ListView(
        children: [
          Hero(
            tag: article.url,
            child: Image.network(
              article.urlToImage!,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const SizedBox(height: 220, child: Icon(Icons.broken_image)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(article.title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('By: ${article.author}'),
                Text('Published: $published'),
                const SizedBox(height: 12),
                if (article.description != null)
                  Text(article.description!,
                      style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 12),
                if (article.content != null) Text(article.content!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // SESUAIKAN DENGAN BASE PROJECT (webview/route)
                    Navigator.pushNamed(
                      context,
                      '/webview',
                      arguments: article.url,
                    );
                  },
                  child: const Text('Read more'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
