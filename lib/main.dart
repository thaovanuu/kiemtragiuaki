import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/viewmodels/news_provider.dart';
import 'presentation/views/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsProvider()),
      ],
      child: const NewsApp(),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});


  static const Color cherryBlossom = Color(0xFFFFB7C5);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      theme: ThemeData(
        useMaterial3: true,
        // Tạo bảng màu dựa trên màu Hoa Anh Đào
        colorScheme: ColorScheme.fromSeed(
          seedColor: cherryBlossom,
          primary: cherryBlossom,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cherryBlossom,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF5F6), // Nền hồng cực nhạt cho dịu mắt
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}