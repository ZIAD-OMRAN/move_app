import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:move_app/core/appimages.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/core/validator.dart';
import 'package:move_app/features/auth/presentation/widgets/dividor.dart';
import 'package:move_app/features/auth/presentation/widgets/navigator_text.dart';
import 'package:move_app/features/auth/presentation/widgets/text_field.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController emialcontroller;
  late final TextEditingController passwordcontroller;

  @override
  void initState() {
    super.initState();
    emialcontroller = TextEditingController();
    passwordcontroller = TextEditingController();
  }

  @override
  void dispose() {
    emialcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15.r),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 20,
              children: [
                Center(child: Image.asset(Appimages.logo, width: 121.w)),

                Gap(15.h),

                CustomTextField(
                  hintText: 'Email',
                  controller: emialcontroller,
                  validator: Validators.validateEmail,
                  prefixIcon: const Icon(Icons.email),
                ),

                CustomTextField(
                  hintText: 'Password',
                  controller: passwordcontroller,
                  obscureText: true,
                  validator: Validators.validatePassword,
                  prefixIcon: const Icon(Icons.lock),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: NavigatorText(
                    text: 'Forget Password ?',
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.forgetpassword);
                    },
                  ),
                ),

                Textbutton(
                  text: 'Login',
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(
                        context,
                        RouteNames.forgetpassword,
                      );
                    }
                  },
                ),

                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Don’t Have Account ? ',
                      style: TextStyle(color: Colors.white),
                    ),
                    NavigatorText(
                      text: 'Create one',
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.register);
                      },
                    ),
                  ],
                ),

                Dividors(),

                Textbutton(
                  image: SvgPicture.asset(Appimages.google),
                  text: 'Login With Google',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
