import 'package:news_app_sun_c15/model/NewsResponse.dart';

//todo: interface news repository
abstract class NewsRepository {
  Future<NewsResponse?> getNewsBySourceId(String sourceId);
}
