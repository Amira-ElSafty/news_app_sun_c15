import 'package:news_app_sun_c15/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app_sun_c15/data/repository/sources/repository/source_repository.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';

//todo: source repository => impl
class SourceRepositoryImpl implements SourceRepository {
  SourceRemoteDataSource remoteDataSource;

  SourceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<SourceResponse?> getSources(String categoryId) {
    return remoteDataSource.getSources(categoryId);
  }
}
