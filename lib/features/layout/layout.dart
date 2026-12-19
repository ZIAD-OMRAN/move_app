import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/core/di/injection.dart';
import 'package:move_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:move_app/features/home/presentation/pages/home.dart';
import 'package:move_app/features/profile/presentation/pages/profile.dart';
import 'package:move_app/features/search/presentation/cubit/search_cubit.dart';
import 'package:move_app/features/search/presentation/pages/search_screen.dart';

class Layout extends StatefulWidget {
  const Layout({super.key});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  int selectedindex = 0;

  List page = [
    BlocProvider(
      create: (context) => getIt<HomeCubit>()..getMoviesList(),
      child: const Home(),
    ),

    BlocProvider(
      create: (context) => getIt<SearchCubit>(),
      child:const SearchScreen(),
    ),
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
