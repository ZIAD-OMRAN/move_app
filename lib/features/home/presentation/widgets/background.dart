import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';

class MovieBackground extends StatelessWidget {
  const MovieBackground({super.key, required this.currentMovie});

  final Moveentity currentMovie;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        layoutBuilder: (currentChild, previousChildren) {
          return Stack(
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          );
        },
        child: CachedNetworkImage(
          key: ValueKey(currentMovie.background ?? currentMovie.poster),
          imageUrl: currentMovie.background ?? currentMovie.poster ?? '',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          placeholder: (context, url) => const ColoredBox(color: Colors.black),
          errorWidget: (context, url, error) =>
              const ColoredBox(color: Colors.black),
        ),
      ),
    );
  }
}
