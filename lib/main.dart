import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/core/appthem.dart';
import 'package:move_app/features/auth/presentation/pages/forgetpassword.dart';
import 'package:move_app/features/auth/presentation/pages/login_screen.dart';
import 'package:move_app/features/auth/presentation/pages/register_screeen.dart';
import 'package:move_app/features/onbording/presentation/pages/onbording.dart';
import 'package:move_app/splach/splach_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: RouteNames.splacheRoute,
        routes: {
          RouteNames.splacheRoute: (context) => SplachScreen(),
          RouteNames.onbordingRoute: (context) => Onbording(),
          RouteNames.login: (context) => LoginScreen(),
          RouteNames.forgetpassword: (context) => ForgetpasswordPage(),
          RouteNames.register: (context) => RegisterScreeen(),
        },
      ),
    );
  }
}
