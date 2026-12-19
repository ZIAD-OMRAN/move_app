import 'package:injectable/injectable.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@injectable
class GooglSing {
  final AuthContract _authContract;

  GooglSing({required this._authContract});
  Future<Respons<UserEntity>> call() async =>
      await _authContract.loginWithgoogle();
}
