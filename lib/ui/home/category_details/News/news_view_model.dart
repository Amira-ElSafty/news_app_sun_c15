import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/model/NewsResponse.dart';

class NewsViewModel extends ChangeNotifier {
  //todo: hld data - handle logic
  List<News>? newsList;

  String? errorMessage;

  void getNewsBySourceId(String sourceId) async {
    try {
      var response = await ApiManager.getNewsBySourceId(sourceId);
      if (response?.status == 'error') {
        //todo:error
        errorMessage = response!.message!;
      } else {
        //todo: success
        newsList = response!.articles!;
      }
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }
}
