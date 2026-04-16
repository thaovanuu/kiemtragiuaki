import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/news_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    const cherryColor = Color(0xFFFFB7C5);

    return Scaffold(
      appBar: AppBar(title: const Text('Tin Đã Lưu')),
      body: provider.favorites.isEmpty
          ? const Center(child: Text('Chưa có tin yêu thích nào 🌸'))
          : ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final article = provider.favorites[index];
          return Card(
            elevation: 0.5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(article.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
              ),
              title: Text(article.title, maxLines: 2),
              trailing: IconButton(
                icon: const Icon(Icons.favorite_rounded, color: cherryColor),
                onPressed: () => provider.toggleFavorite(article),
              ),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => DetailScreen(article: article))),
            ),
          );
        },
      ),
    );
  }
}