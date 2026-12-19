import '../entities/move_entity.dart';

abstract class HomeRepo {
  Future<List<Moveentity>> getMoviesList();
}
