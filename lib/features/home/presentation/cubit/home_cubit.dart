import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/logger/logger.dart';

import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/home/domain/usecases/home_page_movie.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final MovieUseCase useCase;

  HomeCubit({required this.useCase}) : super(HomeInitial());

  Future<void> getMoviesList() async {
    AppLogger.logger.i('movie list start');
    emit(Homeloading());
    try {
      final movies = await useCase();
      AppLogger.logger.i('list sucsess');
      emit(Homesucsess(moveentity: movies));
    } catch (e) {
      AppLogger.logger.i('list fail');
      emit(HomeError(message: e.toString()));
    }
  }
}
