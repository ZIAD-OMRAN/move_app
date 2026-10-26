import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/features/profile/presentation/pages/profile.dart';

class Layout extends StatefulWidget {
  const Layout({super.key});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  int selectedindex = 0;

  List page = [
    Container(color: Colors.amber),

    Container(color: Colors.red),
    Container(color: Colors.white),
    ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8).r,
          height: 61.h,
          decoration: BoxDecoration(
            color: Appcolor.graycolor,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              enableFeedback: false,
              selectedFontSize: 12.sp,
              unselectedFontSize: 12.sp,
              iconSize: 24.sp,
              currentIndex: selectedindex,
              onTap: (value) {
                setState(() {
                  selectedindex = value;
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label: 'Explore',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.explore),
                  label: 'Explore',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
      body: page[selectedindex],
    );
  }
}
