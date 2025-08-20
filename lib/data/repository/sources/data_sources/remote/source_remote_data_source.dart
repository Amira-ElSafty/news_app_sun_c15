import 'package:news_app_sun_c15/model/SourceResponse.dart';

//todo: interface source remote data source (ds)
abstract class SourceRemoteDataSource {
  Future<SourceResponse?> getSources(String categoryId);
}
