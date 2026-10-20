import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthContract {
  Future<Respons<void>> register(
    UserEntity user,
    String email,

    String password,
    String repassword,
  );

  Future<Respons<UserEntity>> login(String emial, String password);
}
