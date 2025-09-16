import 'package:news_udemy/models/topHeadLine_model.dart';

abstract class HomeState {}

class HomeInitialState extends HomeState {}

class LoadingTopHeadLineState extends HomeState {}

class SucessTopHeadLineState extends HomeState {
  final ArticlesModel topheadline;
  SucessTopHeadLineState(this.topheadline);
  
}

class errorTopHeadLineState extends HomeState {
  final String error;
  errorTopHeadLineState(this.error);
}
