import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/news_provider.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    const cherryColor = Color(0xFFFFB7C5);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin Tức Cá Nhân', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_rounded, color: Colors.white),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const FavoriteScreen())),
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm tin tức...',
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.search, color: cherryColor),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => context.read<NewsProvider>().searchNews(value),
            ),
          ),
        ),
      ),
      body: _buildBody(context, provider, cherryColor),
    );
  }

  Widget _buildBody(BuildContext context, NewsProvider provider, Color themeColor) {
    if (provider.isLoading) {
      return Center(child: CircularProgressIndicator(color: themeColor));
    }

    if (provider.errorMessage.isNotEmpty && provider.articles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, size: 60, color: themeColor.withOpacity(0.8)),
            const SizedBox(height: 16),
            Text(provider.errorMessage),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: themeColor, foregroundColor: Colors.white),
              onPressed: () => provider.loadNews(),
              child: const Text("Thử lại"),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: themeColor,
      // THÊM THÔNG BÁO KHI VÀO ĐÂY:
      onRefresh: () async {
        // Đợi quá trình tải dữ liệu hoàn tất
        await context.read<NewsProvider>().loadNews();

        if (context.mounted) {
          final errorMessage = context.read<NewsProvider>().errorMessage;

          if (errorMessage.isEmpty) {
            // THÀNH CÔNG: Hiện SnackBar màu hồng
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Đã cập nhật tin tức mới nhất 🌸', style: TextStyle(fontWeight: FontWeight.bold)),
                backgroundColor: themeColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                duration: const Duration(seconds: 2),
              ),
            );
          } else {
            // CÓ LỖI MẠNG/API: Hiện SnackBar cảnh báo màu đỏ
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                backgroundColor: Colors.redAccent, // Màu đỏ cảnh báo
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        }
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: provider.articles.length,
        itemBuilder: (context, index) {
          final article = provider.articles[index];

          return Card(
            color: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 1,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => DetailScreen(article: article))),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        article.imageUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 100, height: 100, color: themeColor.withOpacity(0.2),
                          child: Icon(Icons.broken_image, color: themeColor),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            article.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.grey[700], fontSize: 13),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.calendar_today, size: 12, color: themeColor),
                              const SizedBox(width: 4),
                              Text(
                                article.publishedAt.toString().substring(0, 10),
                                style: TextStyle(
                                    color: themeColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}