import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton.dart';

class Bottons extends StatelessWidget {
  const Bottons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0).r,
      child: Row(
        spacing: 8.w,
        children: [
          Expanded(flex: 2, child: Textbutton(text: 'Edit Profile')),
          Expanded(
            flex: 1,
            child: Textbutton(text: 'Exit', color: Appcolor.redcolor),
          ),
        ],
      ),
    );
  }
}
