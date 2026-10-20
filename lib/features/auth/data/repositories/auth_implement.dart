import 'package:injectable/injectable.dart';
import 'package:move_app/core/network/filauer.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/data/datasources/auth_source.dart';
import 'package:move_app/features/auth/data/models/mapper.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@Injectable(as: AuthContract)
class AuthImplement implements AuthContract {
  final Authsource source;

  AuthImplement({required this.source});
  @override
  Future<Respons<UserEntity>> login(String email, String password) async {
    try {
      final user = await source.login(email, password);
      if (user == null) {
        return FalierResponse(
          failure: FailureModel(
            errorMessage: 'User data not found',
            errorCode: 'USER_NOT_FOUND',
          ),
        );
      } else {
        return Sucsess<UserEntity>(user);
      }
    } catch (e) {
      return FalierResponse(failure: Failure.handleError(e));
    }
  }

  @override
  Future<Respons<void>> register(
    UserEntity user,
    String emial,
    String password,
    String repassword,
  ) async {
    try {
      await source.register(user.toModel(email: emial), password);
      return Sucsess<void>(null);
    } catch (e) {
      return FalierResponse(failure: Failure.handleError(e));
    }
  }
}
