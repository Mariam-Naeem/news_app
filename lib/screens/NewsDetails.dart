import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/styles/AppColor.dart';
import 'package:news_udemy/widget/space.dart';

class NewsdetailsScreen extends StatelessWidget {
  final Article article;
  const NewsdetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,

        child: Stack(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage ?? "",
                  width: double.infinity,
                  height: 250.h,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 206.h,
                    color: Colors.grey[300],
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    "assets/news.jpg",
                    // حطي هنا مسار الصورة الثابتة
                    height: 250.h,
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 250.h,
              child: Container(
                padding: EdgeInsets.only(top: 24, left: 24, right: 24),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height - 250.h,
                decoration: BoxDecoration(
                  color: Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28.r),
                    topRight: Radius.circular(28.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title ?? "",
                        style: TextStyle(
                          color: Appcolor.blackColor,
                          fontSize: 18,
                        ),
                      ),
                      heightSpace(23),
                      Text(
                        "${article.author ?? "no author name"} • "
                        "${article.publishedAt != null ? DateFormat('yyyy-MM-dd – kk:mm').format(article.publishedAt) : "unknown date"}",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),

                      heightSpace(22),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,

                        child: Text(
                          article.description.toString() ?? "",
                          style: TextStyle(
                            color: Appcolor.blackColor,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
