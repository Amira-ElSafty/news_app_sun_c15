import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/data/repository/news/repository/news_repository.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/cubit/news_states.dart';

@injectable
class NewsViewModel extends Cubit<NewsStates> {
  NewsRepository newsRepository;

  NewsViewModel({required this.newsRepository}) : super(NewsLoadingState());

  //todo: hold data - handle logic
  void getNewsBySourceId(String sourceId) async {
    try {
      //todo: loading
      emit(MessageState());
      emit(NewsLoadingState());
      var response = await newsRepository.getNewsBySourceId(sourceId);
      if (response?.status == 'error') {
        //todo: error => server
        emit(NewsErrorState(errorMessage: response!.message!));
        return;
      }
      if (response?.status == 'ok') {
        //todo: success
        emit(NewsSuccessState(newsList: response!.articles!));
        return;
      }
    } catch (e) {
      //todo: error
      emit(NewsErrorState(errorMessage: e.toString()));
    }
  }
}
