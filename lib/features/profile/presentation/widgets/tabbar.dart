import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appcolors.dart';

class Tabbar extends StatelessWidget {
  const Tabbar({super.key});

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        TabBar(
                          splashFactory: NoSplash.splashFactory,

                          indicatorColor: Colors.amber,
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          indicatorWeight: 2.w,
                          labelColor: Appcolor.secondarycolor,
                          unselectedLabelColor: Colors.white,

                          labelStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                          ),

                          tabs: [
                            Padding(
                              padding: EdgeInsets.all(8.0).r,
                              child: Tab(
                                icon: Icon(
                                  Icons.format_list_bulleted,
                                  size: 40.h,
                                ),
                                text: 'Watch List',
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.all(8.0).r,
                              child: Tab(
                                icon: Icon(Icons.folder, size: 40.h),
                                text: 'History',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
  }
}