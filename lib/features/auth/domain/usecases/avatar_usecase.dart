import 'package:dicebear_core/dicebear_core.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@injectable
class GenertaeAvatarUsecase {
  final AuthContract _contract;

  GenertaeAvatarUsecase({required this._contract});
  Avatar call(String seed) => _contract.generateAvatar(seed);
}

@injectable
class GetAvatarUsecase {
  final AuthContract _contract;

  GetAvatarUsecase({required this._contract});
  Future<String> call(String seed) => _contract.getavater(seed);
}
