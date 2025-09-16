import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_udemy/cubit/search_state.dart';
import 'package:news_udemy/service/search_result_service.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(initialSearchState());
  final SearchResultService searchResultService = SearchResultService();
  Future<void> getSearch(String query) async {
    emit(initialSearchState());
    try{
      final response = await searchResultService.getSearchResultService(query);
    emit(SucessSearchState(response));
    }
    catch(e){
      emit(errorSearchState(e.toString()));
    }
    
  }
  
}
