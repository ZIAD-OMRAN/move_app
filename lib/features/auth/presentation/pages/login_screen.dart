import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:move_app/core/appimages.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/core/validator.dart';
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:move_app/features/auth/presentation/widgets/acount_check.dart';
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

  late final TextEditingController _emialcontroller;
  late final TextEditingController _passwordcontroller;

  @override
  void initState() {
    super.initState();
    _emialcontroller = TextEditingController();
    _passwordcontroller = TextEditingController();
  }

  @override
  void dispose() {
    _emialcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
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
                    controller: _emialcontroller,
                    validator: Validators.validateEmail,
                    prefixIcon: const Icon(Icons.email),
                  ),

                  CustomTextField(
                    hintText: 'Password',
                    controller: _passwordcontroller,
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

                  BlocListener<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is Authloading) {
                        CircularProgressIndicator();
                      } else if (state is AuthErorr) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.failure.errorMessage)),
                        );
                      } else if (state is AuthSucsess) {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteNames.mianlyout,
                        );
                      }
                    },
                    child: Textbutton(
                      text: 'Login',
                      onTap: () async {
                        if (_formKey.currentState!.validate()) {
                          await context.read<AuthCubit>().login(
                            _emialcontroller.text,
                            _passwordcontroller.text,
                          );
                        }
                      },
                    ),
                  ),
                  AcountCheck(
                    longtext: 'Don’t Have Account ? ',
                    text: 'Create one',
                    routeName: RouteNames.register,
                  ),

                  Dividors(),

                  Textbutton(
                    image: SvgPicture.asset(Appimages.google),
                    text: 'Login With Google',
                    onTap: () async {
                      await context.read<AuthCubit>().loginWithgoogle();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
