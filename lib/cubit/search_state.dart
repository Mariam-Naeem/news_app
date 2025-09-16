import 'package:news_udemy/models/topHeadLine_model.dart';

class SearchState {}

class initialSearchState extends SearchState {}

class SucessSearchState extends SearchState {
  final ArticlesModel searchModel;
  SucessSearchState(this.searchModel);
}

class errorSearchState extends SearchState {
  final String error;
  errorSearchState(this.error);
}
