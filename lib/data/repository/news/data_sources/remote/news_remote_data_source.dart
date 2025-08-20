import 'package:news_app_sun_c15/model/NewsResponse.dart';

//todo: interface news remote data source (ds)
abstract class NewsRemoteDataSource {
  Future<NewsResponse?> getNewsBySourceId(String sourceId);
}
