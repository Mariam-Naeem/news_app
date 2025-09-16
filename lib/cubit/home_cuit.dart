import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_udemy/cubit/home_state.dart';
import 'package:news_udemy/service/home_screen_services.dart';

class HomeCuit extends Cubit<HomeState> {
  HomeCuit() : super(HomeInitialState());
  final HomeScreenServices HomeRepo = HomeScreenServices();
  Future<void> getHeadLineServices() async {
    try {
      final Response = await HomeRepo.getHeadLineServices();
      emit(SucessTopHeadLineState(Response));
    } catch (e) {
      emit(errorTopHeadLineState(e.toString()));
    }
  }
}
