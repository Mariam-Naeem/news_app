import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_udemy/cubit/home_cuit.dart';
import 'package:news_udemy/cubit/home_state.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/routing/appRouter.dart';
import 'package:news_udemy/service/api_endPoints.dart';
import 'package:news_udemy/service/dio.dart';
import 'package:news_udemy/service/home_screen_services.dart';
import 'package:news_udemy/styles/AppColor.dart';
import 'package:news_udemy/styles/textStyle.dart';
import 'package:news_udemy/widget/article_card_widget.dart';
import 'package:news_udemy/widget/custom_category_item_widget.dart';
// import 'package:news_udemy/widget/futureBuilder.dart';
import 'package:news_udemy/widget/search_text_field.dart';
import 'package:news_udemy/widget/space.dart';
import 'package:news_udemy/widget/top_headLine.dart';
import 'package:intl/intl.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  void initState() {
    // DioHelper().getRequest(
    //   endpoint: ApiEndpoints.TopheadLINE,
    //   query: {"apiKey": "0f8e745ca6a5431f93122a400428c0e8", "country": "us"},
    // );
    context.read<HomeCuit>().getHeadLineServices();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        toolbarHeight: 120.h,
        backgroundColor: Color(0xffE9EEFA),
        title: Text(
          "explore".tr(),
          style: TextStyle(color: Appcolor.blackColor, fontSize: 32.sp),
        ),
        actions: [
          SearchTextField(),
          IconButton(
            onPressed: () async {
              Locale newLocale;
              if (context.locale.languageCode == "en") {
                newLocale = Locale("ar");
              } else {
                newLocale = Locale("en");
              }

              await context.setLocale(newLocale); // تأكد إن التغيير حصل
              AppStyling.language =
                  newLocale.languageCode; // دلوقتي القيمة صحيحة
            },
            icon: Icon(Icons.language),
          ),
        ],
      ),
      body: BlocBuilder<HomeCuit, HomeState>(
        builder: (context, state) {
          if (state is LoadingTopHeadLineState) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          } else if (state is errorTopHeadLineState) {
            return Center(child: Text('no result'));
          } else if (state is SucessTopHeadLineState) {
            ArticlesModel articlesModel = state.topheadline;
            return Column(
              children: [
                heightSpace(16),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: 32.w,
                  ), //عشان اختلاف الاتجاهات سواء عربي او انجلش
                  child: SizedBox(
                    height: 40,
                    child: ListView(
                      physics: BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      children: [
                        CustomCategoryItemWidget(
                          title: "travel".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoute.SearchResultScreen,
                              extra: "travel".tr(),
                            );
                          },
                        ),

                        CustomCategoryItemWidget(
                          title: "technology".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoute.SearchResultScreen,
                              extra: "technology".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "entertainment".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoute.SearchResultScreen,
                              extra: "entertainment".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "business".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoute.SearchResultScreen,
                              extra: "business".tr(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                heightSpace(24),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        TopHeadlineItem(article: articlesModel.articles[0]),

                        heightSpace(16),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 32.w),
                    child: ListView.builder(
                      itemCount: articlesModel.articles.length,
                      itemBuilder: (context, index) {
                        Article article = articlesModel.articles![index];
                        return ArticleCardWidget(article: article);
                      },
                    ),
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text(''));
          }
        },
      ),
    );
  }
}
