import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/api_constants/api_const.dart';
import 'package:move_app/features/home/data/models/home_movie/movie.dart';

abstract class MovieRemotData {
  Future<List<Movie>> getmovie();
}

@LazySingleton(as: MovieRemotData)
class MovieRemotImplemnt implements MovieRemotData {
  final Dio dio;

  new({required this.dio});
  @override
  Future<List<Movie>> getmovie() async {
    final response = await dio.get(
      ApiConst.movies,
      queryParameters: {'limit': 20, 'page': 1},
    );
    final movie = response.data['data']['movies'] as List;
    return movie.map((movie) => Movie.fromJson(movie)).toList();
  }
}
