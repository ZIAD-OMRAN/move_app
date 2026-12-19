import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appimages.dart';

class Watch extends StatelessWidget {
  const Watch({super.key});

  @override
  Widget build(BuildContext context) {
    return  IgnorePointer(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset(
                Appimages.whatch,
                width: 267.w,
                height: 93.h,
                fit: BoxFit.contain,
              ),
            ),
          );
  }
}