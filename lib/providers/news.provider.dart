import 'package:flutter/material.dart';
import 'package:yb_news/helpers/api.dart';
import 'package:yb_news/models/topNews.mode.dart';
import 'package:yb_news/utils/const.dart';

class NewsProvider with ChangeNotifier {
  bool isDataEmpty = true;
  bool isLoading = true;
  bool isLoadingSearch = true;
  TopNewsModel? resNews;
  TopNewsModel? reseSearch;

  void setLoading(data) {
    isLoading = data;
    notifyListeners();
  }

  Future<void> getTopNews() async {
    try {
      final res = await api(
        '${baseUrl}top-headlines?country=us&apiKey=$apiKey',
      );

      if (res.statusCode == 200) {
        resNews = TopNewsModel.fromJson(res.data);
      } else {
        resNews = TopNewsModel();
      }
    } catch (e) {
      resNews = TopNewsModel();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> search(String search) async {
    isLoadingSearch = true;
    isDataEmpty = false;
    notifyListeners();
    try {
      final res = await api(
        '${baseUrl}everything?q=$search&sortBy=popularity&apiKey=$apiKey',
      );

      if (res.statusCode == 200) {
        reseSearch = TopNewsModel.fromJson(res.data);
      } else {
        reseSearch = TopNewsModel();
      }
    } catch (e) {
      reseSearch = TopNewsModel();
    }

    isLoadingSearch = false;
    notifyListeners();
  }
}
