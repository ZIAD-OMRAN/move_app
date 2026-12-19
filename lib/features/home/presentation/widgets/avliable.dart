import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appimages.dart';

class Avliable extends StatelessWidget {
  const Avliable({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.only(top: 18.h),
          child: Image.asset(
            Appimages.avliable,
            width: 267.w,
            height: 93.h,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
