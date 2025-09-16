import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_udemy/cubit/search_cubit.dart';
import 'package:news_udemy/cubit/search_state.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/service/search_result_service.dart';
import 'package:news_udemy/styles/AppColor.dart';
import 'package:news_udemy/styles/textStyle.dart';
import 'package:news_udemy/widget/article_card_widget.dart';
// import 'package:news_udemy/widget/futureBuilder.dart';
import 'package:news_udemy/widget/space.dart';
import 'package:news_udemy/widget/top_headLine.dart';

class Searchresultscreen extends StatefulWidget {
  Searchresultscreen({super.key, required this.query});
  final String query;

  @override
  State<Searchresultscreen> createState() => _SearchresultscreenState();
}

class _SearchresultscreenState extends State<Searchresultscreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchCubit>().getSearch(widget.query);
  }

  @override
  Widget build(BuildContext context) {
    AppStyling.language = context.locale.languageCode;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Appcolor.WhiteColor,
        title: Text('Search result'.tr(), style: AppStyling.PrimaryHeadLine),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state is initialSearchState) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          } else if (state is errorSearchState) {
            return Center(child: Text('no result'));
          } else if (state is SucessSearchState) {
            ArticlesModel SearchModel = state.searchModel;
            return Column(
              children: [
                heightSpace(24),

                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 32.w),
                    child: ListView.builder(
                      itemCount: SearchModel.articles.length,
                      itemBuilder: (context, index) {
                        Article article = SearchModel.articles![index];
                        return ArticleCardWidget(article: article);
                      },
                    ),
                  ),
                ),
              ],
            );
            ;
          } else {
            return Text('');
          }
        },
      ),
    );
  }
}
