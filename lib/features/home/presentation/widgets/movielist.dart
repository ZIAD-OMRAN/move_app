import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/presentation/widgets/moviecard.dart';

class Movielist extends StatefulWidget {
  const Movielist({super.key, required this.movies});
  final List<Moveentity> movies;

  @override
  State<Movielist> createState() => _MovielistState();
}

class _MovielistState extends State<Movielist> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return Gap(15);
        },
        itemCount: widget.movies.length,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(right: 50, left: 10),

        itemBuilder: (context, index) {
          final movie = widget.movies[index];

          return Moviecard(movie: movie);
        },
      ),
    );
  }
}
