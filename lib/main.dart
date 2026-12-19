import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/core/appthem.dart';
import 'package:move_app/core/di/injection.dart';
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:move_app/features/auth/presentation/pages/forgetpassword.dart';
import 'package:move_app/features/auth/presentation/pages/login_screen.dart';
import 'package:move_app/features/auth/presentation/pages/register_screeen.dart';
import 'package:move_app/features/home/presentation/pages/home.dart';
import 'package:move_app/features/layout/layout.dart';
import 'package:move_app/features/onbording/presentation/pages/onbording.dart';
import 'package:move_app/features/profile/presentation/pages/profile.dart';
import 'package:move_app/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:move_app/splach/splach_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();

  await configureDependencies();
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
      child: BlocProvider(
        create: (context) => getIt<AuthCubit>()..checklogin(),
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
            RouteNames.homepage: (context) => Home(),
            RouteNames.mianlyout: (context) => Layout(),
            RouteNames.profile: (context) => ProfilePage(),
          },
        ),
      ),
    );
  }
}
