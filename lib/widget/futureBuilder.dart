import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/routing/appRouter.dart';
import 'package:news_udemy/service/home_screen_services.dart';
import 'package:news_udemy/widget/article_card_widget.dart';
import 'package:news_udemy/widget/custom_category_item_widget.dart';
import 'package:news_udemy/widget/space.dart';
import 'package:news_udemy/widget/top_headLine.dart';

class Futurebuilder extends StatelessWidget {
   Futurebuilder({super.key,});
 
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: HomeScreenServices().getHeadLineServices(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: Colors.black));
        }
        if (snapshot.hasData) {
          ArticlesModel topheadLine = snapshot.data! as ArticlesModel;

          if (topheadLine.totalResults == 0) {
            return Center(child: Text('no result'));
          }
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
                      TopHeadlineItem(article:  topheadLine.articles[0]),
                  
                      heightSpace(16),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: ListView.builder(
                    itemCount: topheadLine.articles.length,
                    itemBuilder: (context, index) {
                      Article article = topheadLine.articles![index];
                      return ArticleCardWidget(article: article);
                    },
                  ),
                ),
              ),
            ],
          );
        }
        return Center(child: Text('some thing error'));
      },
    );
  }
}
