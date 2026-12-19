import 'package:injectable/injectable.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/domain/repositories/home_repo.dart';

@injectable
class MovieUseCase {
  final HomeRepo homerepo;
  MovieUseCase(this.homerepo);

  Future<List<Moveentity>> call() async {
    return await homerepo.getMoviesList();
    
  }
}
