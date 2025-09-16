import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCategoryItemWidget extends StatelessWidget {
  CustomCategoryItemWidget({super.key, required this.title,required this.onTap});
  String title;
  void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 16.w),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 6.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffE9EEFA)),
          borderRadius: BorderRadius.circular(56.r),
          color: Colors.transparent,
        ),
        child: Text(title),
      ),
    );
  }
}
