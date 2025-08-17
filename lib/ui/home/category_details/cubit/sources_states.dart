import 'package:news_app_sun_c15/model/SourceResponse.dart';

abstract class SourceStates {}

/// parent

class SourceLoadingState extends SourceStates {}

class SourceInitialState extends SourceStates {}

class SourceErrorState extends SourceStates {
  String errorMessage;

  SourceErrorState({required this.errorMessage});
}

class SourceSuccessState extends SourceStates {
  List<Source> sourcesList;

  SourceSuccessState({required this.sourcesList});
}
