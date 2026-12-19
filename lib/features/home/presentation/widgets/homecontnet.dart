import 'package:flutter/material.dart';
import 'package:move_app/core/appcolors.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/presentation/widgets/futuremovie.dart';
import 'package:move_app/features/home/presentation/widgets/movielist.dart';

class Homecontnet extends StatelessWidget {
  const Homecontnet({super.key, required this.movies});
  final List<Moveentity> movies;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Futuremovie(movies: movies),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Action',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  Text(
                    'See More',
                    style: TextStyle(
                      color: Appcolor.secondarycolor,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            Movielist(movies: movies),
          ],
        ),
      ),
    );
  }
}
