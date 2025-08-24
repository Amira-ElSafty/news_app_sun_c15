//todo: interface => source local ds
import 'package:news_app_sun_c15/model/SourceResponse.dart';

abstract class SourceLocalDataSource {
  Future<SourceResponse?> getSources(String categoryId);

  void saveSources(SourceResponse? sourceResponse, String categoryId);
}
