import 'package:flutter/material.dart';
import '../../data/models/article.dart';
import '../../data/services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Article> _articles = [];
  List<Article> _searchResults = [];
  final List<Article> _favorites = [];

  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  List<Article> get articles => _searchQuery.isEmpty ? _articles : _searchResults;
  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  NewsProvider() {
    loadNews();
  }

  Future<void> loadNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _articles = await _apiService.fetchArticles();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _searchResults = [];
    } else {
      _searchResults = _articles
          .where((article) => article.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    if (_favorites.contains(article)) {
      _favorites.remove(article);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.contains(article);
  }
}