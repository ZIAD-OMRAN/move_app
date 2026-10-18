import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/features/onbording/data/models/onbordingmodle.dart';
import 'package:move_app/features/onbording/usecase/onbordingusecase.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton_borderd.dart';

class PageviewDetails extends StatelessWidget {
  const PageviewDetails({
    super.key,
    required this.page,
    required this.controller,
  });

  final Onbordingmodle page;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          page.title ?? '',
          textAlign: TextAlign.center,

          style: TextStyle(
            fontSize: page.id == 0 ? 30.sp : 24.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            decoration: TextDecoration.none,
          ),
        ),

        Text(
          page.description ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16.sp,
            color: Colors.white,

            decoration: TextDecoration.none,
          ),
        ),
        if (page.id == 0)
          Textbutton(
            text: 'Explor Now',
            onTap: () {
              controller.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
        if (page.id != 0)
          Textbutton(
            text: page.id != 5 ? 'Next' : 'Finish',
            onTap: () async {
              if (page.id == 5) {
                await finishOnboarding();

                if (!context.mounted) return;

                Navigator.pushReplacementNamed(context, RouteNames.login);
              } else {
                controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            },
          ),
        if (page.id != 0 && page.id != 1)
          TextbuttonBorderd(
            text: 'Back',
            onTap: () {
              controller.previousPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
      ],
    );
  }
}
