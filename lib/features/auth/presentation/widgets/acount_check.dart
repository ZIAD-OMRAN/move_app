import 'package:flutter/material.dart';
import 'package:move_app/features/auth/presentation/widgets/navigator_text.dart';

class AcountCheck extends StatelessWidget {
  const AcountCheck({required this.text,required this.longtext,super.key, required this.routeName});
final  String text ;
final  String longtext ;
final  String   routeName ;
  @override
  Widget build(BuildContext context) {
    return Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                       Text(
                     longtext  ,
                        style: TextStyle(color: Colors.white),
                      ),
                      NavigatorText(
                        text: text,
                        onTap: () {
                          Navigator.pushNamed(context, routeName);
                        },
                      ),
                    ],
                  );
  }
}