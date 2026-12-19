import 'package:injectable/injectable.dart';
import 'package:move_app/features/home/data/datasources/movie_remot_data.dart';
import 'package:move_app/features/home/data/mapper/movie_mapper.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/domain/repositories/home_repo.dart';

@LazySingleton(as: HomeRepo)
class Repoimplement implements HomeRepo {
  final MovieRemotData remotData;

  new({required this.remotData});
  @override
  Future<List<Moveentity>> getMoviesList() async {
    final movie = await remotData.getmovie();
    return movie.map((e) => e.toentity()).toList();
  }
}
