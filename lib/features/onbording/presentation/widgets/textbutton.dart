import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';

class Textbutton extends StatelessWidget {
  const Textbutton({super.key, this.onTap, this.text, this.image});

  final void Function()? onTap;
  final String? text;
  final Widget? image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 55.h,
        width: 398.w,
        decoration: BoxDecoration(
          color: Appcolor.secondarycolor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null) ...[image!, SizedBox(width: 8.w)],

            Text(
              text ?? '',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.sp,
                decoration: TextDecoration.none,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
