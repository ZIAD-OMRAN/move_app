import 'package:move_app/features/home/data/models/home_movie/movie.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';

extension MovieMapper on Movie {
  Moveentity toentity() {
    if (id == null || title == null) {
      throw FormatException('Movie Is Messing ');
    }
    return Moveentity(
      movieid: id,
      background: backgroundImage,
      poster: mediumCoverImage,
      rating: rating,
    );
  }
}
