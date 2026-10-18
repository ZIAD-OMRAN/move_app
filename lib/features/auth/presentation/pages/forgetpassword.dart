import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:move_app/core/appimages.dart';
import 'package:move_app/core/validator.dart';
import 'package:move_app/features/auth/presentation/widgets/text_field.dart';
import 'package:move_app/features/onbording/presentation/widgets/textbutton.dart';

class ForgetpasswordPage extends StatefulWidget {
  const ForgetpasswordPage({super.key});

  @override
  State<ForgetpasswordPage> createState() => _ForgetpasswordPageState();
}

class _ForgetpasswordPageState extends State<ForgetpasswordPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController emialcontroller;

  @override
  void initState() {
    super.initState();
    emialcontroller = TextEditingController();
  }

  @override
  void dispose() {
    emialcontroller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forget Password')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(10.0).r,
          child: Column(
            spacing: 15,
            children: [
              Image.asset(Appimages.forgetimage),

              CustomTextField(
                hintText: 'Email',
                controller: emialcontroller,
                validator: Validators.validateEmail,
                prefixIcon: const Icon(Icons.email),
              ),

              Textbutton(
                text: 'Vreify Email',
                onTap: () {
                  if (_formKey.currentState!.validate()) {}
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
