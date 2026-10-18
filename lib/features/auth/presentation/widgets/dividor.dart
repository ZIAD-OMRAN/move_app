import 'package:flutter/material.dart';
import 'package:move_app/core/appcolors.dart';

class Dividors extends StatelessWidget {
  const Dividors({super.key});

  @override
  Widget build(BuildContext context) {
    return   Row(
                children: [
                  const Expanded(
                    child: Divider(
                      color: Appcolor.secondarycolor,
                      endIndent: 20,
                      indent: 30,
                    ),
                  ),

                  const Text(
                    'OR',
                    style: TextStyle(
                      color: Appcolor.secondarycolor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const Expanded(
                    child: Divider(
                      color: Appcolor.secondarycolor,
                      indent: 20,
                      endIndent: 30,
                    ),
                  ),
                ],
              );
  }
}