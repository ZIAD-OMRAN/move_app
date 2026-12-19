import 'package:injectable/injectable.dart';
import 'package:move_app/features/home/domain/entities/move_entity.dart';
import 'package:move_app/features/search/domain/repositories/searchcontract.dart';

@injectable
class SearchUsecase {
  final Searchcontract searchcontract;

  SearchUsecase({required this.searchcontract});
  Future<List<Moveentity>> call(String query) async {
    return await searchcontract.search(query);
  }
}
