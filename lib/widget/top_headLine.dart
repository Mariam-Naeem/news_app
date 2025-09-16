import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/styles/AppColor.dart';
import 'package:news_udemy/widget/space.dart';

class TopHeadlineItem extends StatelessWidget {
  TopHeadlineItem({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 290.w,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage ?? "",
              height: 206.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 206.h,
                color: Colors.grey[300],
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Image.asset(
                "assets/news.jpg", // حطي هنا مسار الصورة الثابتة
                height: 206.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        heightSpace(23),
        Text(
          article.title,
          style: TextStyle(color: Appcolor.blackColor, fontSize: 18),
        ),
        heightSpace(16),
        Text(
  "${article.author ?? "no author name"} • "
  "${article.publishedAt != null 
      ? DateFormat('yyyy-MM-dd – kk:mm').format(article.publishedAt) 
      : "unknown date"}",
  style: TextStyle(color: Colors.grey, fontSize: 18),
),

      ],
    );
  }
}
