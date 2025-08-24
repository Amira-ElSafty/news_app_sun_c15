import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app_sun_c15/data/repository/sources/repository/source_repository.dart';
import 'package:news_app_sun_c15/ui/home/category_details/cubit/sources_states.dart';

@injectable
class SourcesViewModel extends Cubit<SourceStates> {
  SourceRepository sourceRepository;

  SourcesViewModel({required this.sourceRepository})
      : super(SourceLoadingState());

  //todo: hold data - handle logic
  // List<Source>? sourcesList ;
  // String? errorMessage ;
  void getSources(String categoryId) async {
    try {
      //todo : loading
      emit(SourceLoadingState());
      var response = await sourceRepository.getSources(categoryId);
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
