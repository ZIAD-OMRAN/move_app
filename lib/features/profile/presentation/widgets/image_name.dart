import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileUser extends StatelessWidget {
  const ProfileUser({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
                          spacing: 10.h,
                          children: [
                            Image.asset(
                              'assets/images/profileimage.png',
                              height: 111.h,
                            ),
                            Text(
                              'Ziad omran',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
  }
}