import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';

class TextbuttonBorderd extends StatelessWidget {
  const TextbuttonBorderd({super.key, this.onTap, this.text});
  final void Function()? onTap;
  final String? text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 55.h,
        width: 398.w,
        
        decoration: BoxDecoration(
          color: Appcolor.miancolor,
          border: Border.all(color: Appcolor.secondarycolor),

          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Text(
          text!,
          style: TextStyle(
            color: Appcolor.secondarycolor,
            fontSize: 20.sp,
            decoration: TextDecoration.none,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
