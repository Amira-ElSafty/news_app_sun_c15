import 'package:dio/dio.dart';
import 'package:news_app_sun_c15/api/api_constants.dart';
import 'package:news_app_sun_c15/api/app_exception.dart';
import 'package:news_app_sun_c15/api/end_points.dart';
import 'package:news_app_sun_c15/model/NewsResponse.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioApiManager {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://newsapi.org',
    // queryParameters: {
    //   'apiKey': ApiConstants.apiKey,
    // }
  ));

  DioApiManager._() {
    dio.interceptors.add(DioInterceptors());
    dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      error: true,
      compact: true,
      maxWidth: 90,
      enabled: true,
    ));
  }

  //todo: singleton
  static DioApiManager? _dioApiManager;

  static DioApiManager getInstance() {
    return _dioApiManager ??= DioApiManager._();
  }

  Future<SourceResponse?> getSources(String categoryId) async {
    try {
      var response = await dio
          .get(EndPoints.sourceApi, queryParameters: {'category': categoryId});
      var json = response.data; //todo: json
      var sourceResponse = SourceResponse.fromJson(json); //todo: json => object
      return sourceResponse;
      //  return SourceResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
    //todo: throw , rethrow
  }

  Future<NewsResponse?> getNewsBySourceId(String sourceId) async {
    try {
      var response = await dio
          .get(EndPoints.newsApi, queryParameters: {'sources': sourceId});
      var newsResponse = NewsResponse.fromJson(response.data);
      return newsResponse;
    } catch (e) {
      rethrow;
    }
  }
}

class DioInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: implement onRequest
    options.headers.addAll({'X-Api-Key': ApiConstants.apiKey});
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
    print('OnResponse => ${response.statusCode}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // TODO: implement onError
    String message = 'Something went wrong, Please try again';
    try {
      if (err.response != null &&
          err.response!.data is Map &&
          err.response!.data.containsKey('message')) {
        message = err.response!.data['message'];
      } else {
        //todo : fallback message for other bad response types
        switch (err.type) {
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.connectionError:
          case DioExceptionType.receiveTimeout:
          case DioExceptionType.sendTimeout:
            message =
                'Connection time out. Please check your internet connection.';
            break;
          case DioExceptionType.badResponse:
            message =
                'Failed to load data. status code: ${err.response?.statusCode}';
            break;
          case DioExceptionType.cancel:
            message = 'Request was cancelled.';
            break;
          case DioExceptionType.unknown:
            message = 'An unknown network error occurred';
            break;
          default:
            message = 'An unknown error occurred';
            break;
        }
      }
    } catch (e) {
      //todo: if parsing fails , fall back to a generic message
      message = 'An unexpected error occurred : ${e.toString()}';
    }
    handler.next(DioException(
        //todo: base url , headers
        requestOptions: err.requestOptions,
        error: AppException(message: message),
        response: err.response,
        type: err.type,
        message: message));
  }
}
