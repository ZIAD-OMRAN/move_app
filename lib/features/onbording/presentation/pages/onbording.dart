import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/features/onbording/data/models/onbordingmodle.dart';
import 'package:move_app/features/onbording/presentation/widgets/pageview_details.dart';

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  late final PageController controller;
  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: PageView.builder(
        controller: controller,
        itemCount: screens.length,
        itemBuilder: (context, index) {
          final page = screens[index];

          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(page.image ?? '', fit: BoxFit.cover),

              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,

                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 26.h,
                  ),
                  decoration: BoxDecoration(
                    color: Appcolor.miancolor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24.r),
                      topRight: Radius.circular(24.r),
                    ),
                  ),
                  child: PageviewDetails(page: page, controller: controller),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
