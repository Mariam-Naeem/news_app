import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_udemy/routing/appRouter.dart';
import 'package:news_udemy/widget/custom_text_field.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({super.key});

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  bool showtextfield = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showtextfield
            ? CustomTextfield(
                onFieldSubmitted: (value) {
                  GoRouter.of(
                    context,
                  ).pushNamed(AppRoute.SearchResultScreen, extra: value.tr());
                },
                width: 200.w,
                hintText: "Search".tr(),
              )
            : SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              showtextfield = !showtextfield;
            });
          },
          icon: Icon(Icons.search),
        ),
      ],
    );
  }
}
