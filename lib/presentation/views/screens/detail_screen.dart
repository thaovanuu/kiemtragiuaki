import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/article.dart';
import '../../viewmodels/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final isFav = provider.isFavorite(article);
    const cherryColor = Color(0xFFFFB7C5);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết'),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                color: isFav ? Colors.white : Colors.white),
            onPressed: () {
              context.read<NewsProvider>().toggleFavorite(article);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isFav ? 'Đã bỏ yêu thích' : 'Đã lưu vào yêu thích'),
                  backgroundColor: cherryColor,
                ),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(article.imageUrl, width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: cherryColor.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                    child: Text(article.publishedAt.toString().substring(0, 10), style: const TextStyle(color: Colors.pinkAccent, fontSize: 12)),
                  ),
                  const Divider(height: 40, thickness: 1, color: cherryColor),
                  Text(article.body, style: const TextStyle(fontSize: 16, height: 1.8)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}