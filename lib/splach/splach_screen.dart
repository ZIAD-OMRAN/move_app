import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/core/appimages.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:move_app/features/onbording/usecase/onbordingusecase.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) async {
        if (state is Checklogin) {
          if (state.isloged) {
            Navigator.pushReplacementNamed(context, RouteNames.forgetpassword);
          } else {
            final iscomplet = await onbordingcomplet();
            if (!context.mounted) return;
            if (iscomplet) {
              Navigator.pushReplacementNamed(context, RouteNames.login);
            } else {
              Navigator.pushReplacementNamed(
                context,
                RouteNames.onbordingRoute,
              );
            }
          }
        }
      },
      child: Container(
        alignment: Alignment.center,
        color: Appcolor.miancolor,
        child: Lottie.asset(Appimages.splachlotte, repeat: false),
      ),
    );
  }
}
