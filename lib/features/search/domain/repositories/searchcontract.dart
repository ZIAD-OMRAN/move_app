import 'package:move_app/features/home/domain/entities/move_entity.dart';

abstract class Searchcontract {
  Future<List<Moveentity>> search(String query);
}
