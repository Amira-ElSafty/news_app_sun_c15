import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/api/api_constants.dart';
import 'package:news_app_sun_c15/api/end_points.dart';
import 'package:news_app_sun_c15/model/NewsResponse.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';

@singleton
class ApiManager {
  // static ApiManager? _instance; // null , ApiManager
  //
  // //todo: private constructor
  // ApiManager._();
  //
  // static ApiManager getInstance() {
  //   _instance ??= ApiManager._();
  //   return _instance!;
  // }

  /*
  https://newsapi.org/v2/top-headlines/sources?apiKey=500c5a4f9b244f3db92a47f436f1819e
   */
  Future<SourceResponse?> getSources(String categoryId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi,
        {'apiKey': ApiConstants.apiKey, 'category': categoryId});
    try {
      var response = await http.get(url);
      var responseBody = response.body; //todo: String
      //todo: String => json
      var json = jsonDecode(responseBody); // todo: json
      //todo: json => object
      return SourceResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }

  /*
  https://newsapi.org/v2/everything?q=bitcoin&apiKey=500c5a4f9b244f3db92a47f436f1819e
   */
  Future<NewsResponse?> getNewsBySourceId(String sourceId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi,
        {'apiKey': ApiConstants.apiKey, 'sources': sourceId});
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
      // NewsResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      throw e;
    }
  }
}
