import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/data/repository/sources/data_sources/local/source_local_data_source.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';

@Injectable(as: SourceLocalDataSource)
class SourceLocalDataSourceImpl implements SourceLocalDataSource {
  @override
  Future<SourceResponse?> getSources(String categoryId) async {
    var box = await Hive.openBox('SourcesTab');
    // var sourceTab = SourceResponse.fromJson(box.get(categoryId));  //todo: map => object
    var sourceTab = box.get(categoryId);
    return sourceTab;
  }

  @override
  void saveSources(SourceResponse? sourceResponse, String categoryId) async {
    var box = await Hive.openBox('SourcesTab');
    // await box.put(categoryId, sourceResponse?.toJson()); //todo: object => map
    await box.put(categoryId, sourceResponse);
    await box.close();
  }
}
