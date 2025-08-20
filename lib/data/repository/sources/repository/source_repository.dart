import 'package:news_app_sun_c15/model/SourceResponse.dart';

//todo: interface source repository
abstract class SourceRepository {
  Future<SourceResponse?> getSources(String categoryId);
}
