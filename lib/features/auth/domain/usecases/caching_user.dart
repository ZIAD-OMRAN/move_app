import 'package:injectable/injectable.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@injectable
class CachingUser {
  final AuthContract _contract;

  CachingUser({required this._contract});
  Future<bool> call() => _contract.checklogin();
}
