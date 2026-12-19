import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:move_app/features/home/domain/entities/move_entity.dart';

class Moviecard extends StatelessWidget {
  final Moveentity movie;

  const Moviecard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 351.h,
      width: 240.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Movie Poster
            CachedNetworkImage(
              imageUrl: movie.poster ?? '',
              fit: BoxFit.cover,
              placeholder: (context, url) {
                return const ColoredBox(color: Colors.black26);
              },
              errorWidget: (context, url, error) {
                return const ColoredBox(
                  color: Colors.black26,
                  child: Icon(Icons.broken_image, color: Colors.white),
                );
              },
            ),

            // Rating
            Positioned(
              top: 10.h,
              left: 10.w,
              child: Container(
                height: 28.h,
                width: 58.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF121312),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  '${movie.rating} ⭐',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
