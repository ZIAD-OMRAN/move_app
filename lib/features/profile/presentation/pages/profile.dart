import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/features/profile/presentation/widgets/bottons.dart';
import 'package:move_app/features/profile/presentation/widgets/image_name.dart';
import 'package:move_app/features/profile/presentation/widgets/tabbar.dart';
import 'package:move_app/features/profile/presentation/widgets/wishlist_history.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Appcolor.graycolor,
            height: 380.h,
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10).r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [ProfileUser(), WishlistHistory()],
                    ),
                  ),
                  Bottons(),
                  Spacer(),
                  Tabbar(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
