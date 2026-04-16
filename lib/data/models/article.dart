class Article {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final DateTime publishedAt;

  Article({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      // Giả lập hình ảnh và ngày tháng do Mock API của JSONPlaceholder không có
      imageUrl: 'https://picsum.photos/seed/${json['id']}/400/200',
      publishedAt: DateTime.now().subtract(Duration(days: json['id'])),
    );
  }
}