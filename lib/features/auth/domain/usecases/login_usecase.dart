import 'package:injectable/injectable.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@injectable
class LoginUsecase {
  final AuthContract _contract;
  // ignore: prefer_initializing_formals
  LoginUsecase({required AuthContract contract}) : _contract = contract;
  Future<Respons<UserEntity>> call({
    required String emial,
    required String password,
  }) async => await _contract.login(emial, password);
}
