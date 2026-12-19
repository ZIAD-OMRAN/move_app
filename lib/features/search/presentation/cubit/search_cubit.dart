import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/logger/logger.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/search/domain/usecases/search_usecase.dart';

part 'search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchUsecase usecase;
  SearchCubit({required this.usecase}) : super(SearchInitial());

  Future<void> search(String query) async {
    AppLogger.logger.i('search start');
    emit(SearchLoading());

    try {
      final search = await usecase(query);
      AppLogger.logger.i('search done');

      emit(SearchSuccess(moveentity: search));
    } catch (e) {
      emit(SearchError(error: e.toString()));
    }
  }
}
