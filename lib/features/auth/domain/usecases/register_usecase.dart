import 'package:injectable/injectable.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@injectable
class RegisterUsecase {
  final AuthContract _contract;

  // ignore: prefer_initializing_formals
  RegisterUsecase({required AuthContract contract}) : _contract = contract;
  Future<Respons<void>> call({
    required UserEntity user,
    required String password,
    required String repassword,
    required String email,
  }) async => await _contract.register(user, email, password, repassword);
}
