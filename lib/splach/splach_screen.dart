import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/core/appimages.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/features/onbording/usecase/onbordingusecase.dart';

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _SplachScreenState();
}

class _SplachScreenState extends State<SplachScreen> {
  @override
  void initState() {
    super.initState();

    _NavigationScreen();
  }

  Future<void> _NavigationScreen() async {
    await Future.delayed(Duration(seconds: 3));

    final iscomplet = await onbordingcomplet();

    if (!mounted) return;

    if (iscomplet) {
      Navigator.pushReplacementNamed(context, RouteNames.login);
    } else {
      Navigator.pushReplacementNamed(context, RouteNames.onbordingRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: Appcolor.miancolor,
      child: Lottie.asset(Appimages.splachlotte, repeat: false),
    );
  }
}
