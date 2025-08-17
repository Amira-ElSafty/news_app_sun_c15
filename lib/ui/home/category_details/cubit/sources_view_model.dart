import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/ui/home/category_details/cubit/sources_states.dart';

class SourcesViewModel extends Cubit<SourceStates> {
  SourcesViewModel() : super(SourceLoadingState());

  //todo: hold data - handle logic
  // List<Source>? sourcesList ;
  // String? errorMessage ;
  void getSources(String categoryId) async {
    try {
      //todo : loading
      emit(SourceLoadingState());
      var response = await ApiManager.getSources(categoryId);
      if (response?.status == 'error') {
        //todo: server => error
        emit(SourceErrorState(errorMessage: response!.message!));
        return;
      }
      if (response?.status == 'ok') {
        //todo: success
        emit(SourceSuccessState(sourcesList: response!.sources!));
        return;
      }
    } catch (e) {
      //todo: error
      emit(SourceErrorState(errorMessage: e.toString()));
    }
  }
}
