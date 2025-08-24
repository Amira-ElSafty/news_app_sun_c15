import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';

//todo: source remote data source => impl
@Injectable(as: SourceRemoteDataSource)
class SourceRemoteDataSourceImpl implements SourceRemoteDataSource {
  ApiManager apiManager;

  SourceRemoteDataSourceImpl({required this.apiManager});

  @override
  Future<SourceResponse?> getSources(String categoryId) async {
    var response = await apiManager.getSources(categoryId);
    return response;
  }
}
