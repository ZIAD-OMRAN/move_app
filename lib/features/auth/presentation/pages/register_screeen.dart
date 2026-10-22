import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/approutes.dart';
import 'package:move_app/core/validator.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:move_app/features/auth/presentation/widgets/acount_check.dart';
import 'package:move_app/features/auth/presentation/widgets/avatar_pic.dart';
import 'package:move_app/features/auth/presentation/widgets/text_field.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton.dart';

class RegisterScreeen extends StatefulWidget {
  const RegisterScreeen({super.key});

  @override
  State<RegisterScreeen> createState() => _RegisterScreeenState();
}

class _RegisterScreeenState extends State<RegisterScreeen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _emialcontroller;
  late final TextEditingController _passwordcontroller;
  late final TextEditingController _confirmpasswordcontroller;
  late final TextEditingController _phonecontroller;

  late final TextEditingController _namecontroller;

  @override
  void initState() {
    super.initState();
    _emialcontroller = TextEditingController();
    _passwordcontroller = TextEditingController();
    _namecontroller = TextEditingController();
    _confirmpasswordcontroller = TextEditingController();
    _phonecontroller = TextEditingController();
  }

  @override
  void dispose() {
    _emialcontroller.dispose();
    _passwordcontroller.dispose();
    _confirmpasswordcontroller.dispose();
    _namecontroller.dispose();
    _phonecontroller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text('Register')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15.r),
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 20,
                children: [
                  Gap(15.h),
                  AvatarPicker(
                    onAvatarSelected: (seed) {
                      context.read<AuthCubit>().generateAvatar(seed);
                    },
                  ),
                  CustomTextField(
                    hintText: 'Name',
                    controller: _namecontroller,
                    validator: Validators.validateName,
                    prefixIcon: const Icon(Icons.perm_identity),
                  ),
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
                  CustomTextField(
                    hintText: 'Confirm Password',
                    controller: _confirmpasswordcontroller,
                    obscureText: true,
                    validator: (value) => Validators.validateRePassword(
                      value,
                      _passwordcontroller.text,
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                  CustomTextField(
                    hintText: 'Phone',
                    controller: _phonecontroller,

                    validator: Validators.validatePhone,
                    prefixIcon: const Icon(Icons.phone),
                  ),

                  BlocListener<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is Authloading) {
                        Center(child: CircularProgressIndicator());
                      } else if (state is RegisterAuthErorr) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.failure.errorMessage)),
                        );
                      } else if (state is RegisterAuthSucsess) {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteNames.login,
                        );
                      }
                    },

                    child: Textbutton(
                      text: 'Create Account',
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthCubit>().register(
                            UserEntity(
                              name: _namecontroller.text,
                              phone: _phonecontroller.text,
                              avatar: context
                                  .read<AuthCubit>()
                                  .selectedAvatarSeed,
                            ),
                            _passwordcontroller.text,
                            _confirmpasswordcontroller.text,
                            _emialcontroller.text,
                          );
                        }
                      },
                    ),
                  ),

                  AcountCheck(
                    longtext: 'Already Have Account ? ',
                    text: 'Login',
                    routeName: RouteNames.login,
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
