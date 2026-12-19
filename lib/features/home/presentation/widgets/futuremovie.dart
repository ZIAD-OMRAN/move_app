import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/presentation/widgets/avliable.dart';
import 'package:move_app/features/home/presentation/widgets/background.dart';
import 'package:move_app/features/home/presentation/widgets/moviecard.dart';
import 'package:move_app/features/home/presentation/widgets/watch.dart';

class Futuremovie extends StatefulWidget {
  final List<Moveentity> movies;

  const Futuremovie({super.key, required this.movies});

  @override
  State<Futuremovie> createState() => _FuturemovieState();
}

class _FuturemovieState extends State<Futuremovie> {
  late final PageController pageController;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    pageController = PageController(viewportFraction: 0.60);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) {
      return const SizedBox.shrink();
    }

    final currentMovie = widget.movies[currentIndex];

    return SizedBox(
      height: 600.h,
      child: Stack(
        children: [
          // 1. Background of current movie

          MovieBackground(currentMovie: currentMovie),

          // 2. Background Gradient
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black, Colors.transparent, Colors.black],
                ),
              ),
            ),
          ),

          // 3. Movie Carousel
          PageView.builder(
            controller: pageController,
            itemCount: widget.movies.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: pageController,
                builder: (context, child) {
                  double page = currentIndex.toDouble();

                  if (pageController.hasClients &&
                      pageController.page != null) {
                    page = pageController.page!;
                  }

                  final distance = (page - index).abs();

                  final scale = (1 - distance * 0.18).clamp(0.85, 1.0);

                  return Center(
                    child: Transform.scale(scale: scale, child: child),
                  );
                },
                child: Moviecard(movie: widget.movies[index]),
              );
            },
          ),

          const Avliable(),

          const Watch(),
        ],
      ),
    );
  }
}
