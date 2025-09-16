import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/routing/appRouter.dart';
import 'package:news_udemy/styles/AppColor.dart';
import 'package:news_udemy/widget/space.dart';

class ArticleCardWidget extends StatelessWidget {
  ArticleCardWidget({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: InkWell(
        onTap: () {
          GoRouter.of(
            context,
          ).pushNamed(AppRoute.NewsDetailsScreen, extra: article);
        },
        child: Card(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightSpace(23),
                    SizedBox(
                      width: 238.w,
                      child: Text(
                        article.title ?? "",
                        maxLines: 2,
                        style: TextStyle(
                          color: Appcolor.blackColor,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    heightSpace(16),
                    SizedBox(
                      width: 238.w,
                      child: Text(
  "${article.author ?? "no author name"} • "
  "${article.publishedAt != null 
      ? DateFormat('yyyy-MM-dd – kk:mm').format(article.publishedAt) 
      : "unknown date"}",
  style: TextStyle(color: Colors.grey, fontSize: 18),
),

                    ),
                  ],
                ),
              ),

              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage ?? "",
                  height: 80.h,
                  width: 112.w,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 80.h,
                    width: 112.w,
                    color: Colors.grey[300],
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    "assets/news.jpg",
                    height: 80.h,
                    width: 112.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
