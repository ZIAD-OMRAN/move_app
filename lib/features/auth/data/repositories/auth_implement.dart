import 'package:dicebear_core/dicebear_core.dart';
import 'package:injectable/injectable.dart';
import 'package:dicebear_styles/adventurer.dart';
import 'package:move_app/core/network/filauer.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/data/datasources/auth_source.dart';
import 'package:move_app/features/auth/data/localData/caching_data.dart';
import 'package:move_app/features/auth/data/models/mapper.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart';

@Injectable(as: AuthContract)
class AuthImplement implements AuthContract {
  final Authsource source;
  final Cachingsource _cache;

  AuthImplement({required this.source, required this._cache});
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
        if (user.uid != null) {
          getavater(user.avatar!);
          _cache.writeChachingUser(user.uid);
        }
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
      generateAvatar(user.avatar!);
      return Sucsess<void>(null);
    } catch (e) {
      return FalierResponse(failure: Failure.handleError(e));
    }
  }

  @override
  Future<bool> checklogin() async {
    String? uid = await _cache.readChachingUser();
    return uid != null;
  }

  @override
  Avatar generateAvatar(String seed) {
    final style = Style.parse(adventurer);
    return Avatar(style, {
      'seed': seed,
      'size': 128,
      'backgroundColor': ['6C3B9E'],
      'hairColor': ['e5d7a3', 'b9a05f', 'afafaf', '85c2c6', 'dba3be'],
    });
  }

  @override
  Future<String> getavater(String seed) async {
    return generateAvatar(seed).svg;
  }

  @override
  Future<Respons<UserEntity>> loginWithgoogle() async {
    try {
      final user = await source.loginWithGoogle();
      if (user == null) {
        return FalierResponse(
          failure: FailureModel(
            errorMessage: 'User data not found',
            errorCode: 'USER_NOT_FOUND',
          ),
        );
      } else {
        if (user.uid != null) {
          getavater(user.avatar!);
          await _cache.writeChachingUser(user.uid);
        }
        return Sucsess<UserEntity>(user);
      }
    } catch (e) {
      return FalierResponse(failure: Failure.handleError(e));
    }
  }
}
