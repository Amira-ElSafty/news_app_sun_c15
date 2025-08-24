import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_app_sun_c15/model/NewsResponse.dart';

//todo:  news remote ds => impl
@Injectable(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  ApiManager apiManager;

  NewsRemoteDataSourceImpl({required this.apiManager});

  @override
  Future<NewsResponse?> getNewsBySourceId(String sourceId) async {
    //todo: http
    var response = await apiManager.getNewsBySourceId(sourceId);
    return response;
  }
}

class NewsRemoteDataSourceDioImpl implements NewsRemoteDataSource {
  @override
  Future<NewsResponse?> getNewsBySourceId(String sourceId) {
    //todo: dio
    // TODO: implement getNewsBySourceId
    throw UnimplementedError();
  }
}
