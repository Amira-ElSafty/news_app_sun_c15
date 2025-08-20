//todo:  SourceViewModel        => object SourceRepository
// todo: SourceRepository       => object SourceRemoteDataSource
// todo: SourceRemoteDataSource => object ApiManager
//-----------------------------------------------------------------------
//todo:  NewsViewModel        => object NewsRepository
// todo: NewsRepository       => object NewsRemoteDataSource
// todo: NewsRemoteDataSource => object ApiManager

import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/data/repository/news/data_sources/remote/impl/news_remote_data_source_impl.dart';
import 'package:news_app_sun_c15/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_app_sun_c15/data/repository/news/repository/impl/news_repository_impl.dart';
import 'package:news_app_sun_c15/data/repository/news/repository/news_repository.dart';
import 'package:news_app_sun_c15/data/repository/sources/data_sources/remote/impl/source_remote_data_source_impl.dart';
import 'package:news_app_sun_c15/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app_sun_c15/data/repository/sources/repository/impl/source_repository_impl.dart';
import 'package:news_app_sun_c15/data/repository/sources/repository/source_repository.dart';

SourceRepository injectSourceRepository() {
  return SourceRepositoryImpl(remoteDataSource: injectSourceRemoteDataSource());
}

SourceRemoteDataSource injectSourceRemoteDataSource() {
  return SourceRemoteDataSourceImpl(apiManager: injectApiManger());
}

ApiManager injectApiManger() {
  return ApiManager();
}

NewsRepository injectNewsRepository() {
  return NewsRepositoryImpl(remoteDataSource: injectNewsRemoteDataSource());
}

NewsRemoteDataSource injectNewsRemoteDataSource() {
  return NewsRemoteDataSourceImpl(apiManager: injectApiManger());
}
