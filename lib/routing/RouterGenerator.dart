import 'package:flutter/src/widgets/basic.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_udemy/cubit/home_cuit.dart';
import 'package:news_udemy/cubit/search_cubit.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/routing/appRouter.dart';
import 'package:news_udemy/screens/HomeScreen.dart';
import 'package:news_udemy/screens/NewsDetails.dart';

import 'package:news_udemy/screens/SearchResultScreen.dart';

class GenerateRoute {
  static GoRouter router = GoRouter(
    initialLocation: AppRoute.Homescreen,
    routes: [
      GoRoute(
        path: AppRoute.Homescreen,
        name: AppRoute.Homescreen,
        builder: (context, state) =>
            BlocProvider(create: (context) => HomeCuit(), child: Homescreen()),
      ),
      GoRoute(
        path: AppRoute.NewsDetailsScreen,
        name: AppRoute.NewsDetailsScreen,
        builder: (context, state) {
          Article article = state.extra as Article;
          return NewsdetailsScreen(article: article);
        },
      ),

      GoRoute(
        path: AppRoute.SearchResultScreen,
        name: AppRoute.SearchResultScreen,
        builder: (context, state) {
          String query = state.extra as String;
          return BlocProvider(
            create: (context) => SearchCubit(),
            child: Searchresultscreen(query: query),
          );
        },
      ),
    ],
  );
}
