import 'package:flutter/material.dart';
import 'package:news_c15/modules/news/data/api_manager.dart';
import 'package:news_c15/modules/news/data/models/news_response.dart';

class NewsViewModel extends ChangeNotifier {
  int selectedTap = 0;

  List<Source> sources = [];
  List<Articles> articles = [];
  bool isLoading = false;

  Future<void> getNews(String sourceId) async {
    isLoading = true;
    notifyListeners();
    articles = await ApiManager.getNews(sourceId);
    isLoading = false;
    notifyListeners();
  }

  Future<void> getSources(String category) async {
    isLoading = true;
    notifyListeners();
    sources = await ApiManager.getSources(category);
    getNews(sources[0].id ?? "");

    isLoading = false;
    notifyListeners();
  }

  void onTapChange(int index) {
    selectedTap = index;
    getNews(sources[index].id ?? "");
    notifyListeners();
  }
}
