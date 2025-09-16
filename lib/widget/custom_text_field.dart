
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_udemy/styles/AppColor.dart';

class CustomTextfield extends StatelessWidget {
  CustomTextfield({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.width,
    this.ispassword,
    this.controller,
    this.validator, this.onFieldSubmitted,
  });
  final String? hintText;
  final Widget? suffixIcon;
  final double? width;
  final bool? ispassword;
  final void Function(String)? onFieldSubmitted;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      child: TextFormField(
        onFieldSubmitted: onFieldSubmitted,
        controller: controller,
        validator: validator,
        obscureText: ispassword ?? false, //ان الباسورد يختفي سكون زي النقط
        autofocus: false,
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Appcolor.WhiteColor, width: 1),
          ),
          fillColor: Color(0xffE8ECF4),
          filled: true,
          hintText: hintText ?? "",
          hintStyle: TextStyle(
            fontSize: 12.sp,
            color: Color(0xff8391A1),
            fontWeight: FontWeight.w400,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Color(0xffE8ECF4), width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
