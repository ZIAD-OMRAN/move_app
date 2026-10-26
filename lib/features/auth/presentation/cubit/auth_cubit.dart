import 'package:bloc/bloc.dart';
import 'package:dicebear_core/dicebear_core.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/logger/logger.dart';
import 'package:move_app/core/network/filauer.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/usecases/avatar_usecase.dart';
import 'package:move_app/features/auth/domain/usecases/caching_user.dart';
import 'package:move_app/features/auth/domain/usecases/googl_sing.dart';
import 'package:move_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:move_app/features/auth/domain/usecases/register_usecase.dart';

part 'auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  final LoginUsecase _loginUsecase;
  final RegisterUsecase _register;
  final CachingUser _cachingUser;
  final GooglSing _googlSing;
  final GenertaeAvatarUsecase _avatarUsecase;

  AuthCubit({
    required LoginUsecase loginUsecase,
    required RegisterUsecase register,
    required CachingUser cachingUser,
    required this._avatarUsecase,
    required this._googlSing,
  }) : _loginUsecase = loginUsecase,
       _register = register,
       _cachingUser = cachingUser,
       super(AuthInitial());

  Future<void> login(String email, String password) async {
    AppLogger.logger.i('Login started');

    emit(Authloading());

    final response = await _loginUsecase(emial: email, password: password);

    switch (response) {
      case Sucsess():
        AppLogger.logger.i('Login successful');
        emit(AuthSucsess(user: response.data));

      case FalierResponse():
        AppLogger.logger.e('Login failed: ${response.failure.errorCode}');
        emit(AuthErorr(failure: response.failure));
    }
  }

  Future<void> loginWithgoogle() async {
    AppLogger.logger.i('Login started');

    emit(Authloading());

    try {
      final response = await _googlSing();

      switch (response) {
        case Sucsess():
          AppLogger.logger.i('Login successful');
          emit(AuthSucsess(user: response.data));

        case FalierResponse():
          AppLogger.logger.e('Login failed: ${response.failure}');
          emit(AuthErorr(failure: response.failure));
      }
    } catch (e, stackTrace) {
      AppLogger.logger.e(
        'Google login failed in repository',
        error: e,
        stackTrace: stackTrace,
      );

      emit(AuthErorr(failure: Failure.handleError(e)));
    }
  }

  Future<void> register(
    UserEntity user,
    String password,
    String repassword,
    String email,
  ) async {
    AppLogger.logger.i('Registration started');

    emit(Authloading());

    final response = await _register(
      email: email,
      password: password,
      repassword: repassword,
      user: user,
    );

    switch (response) {
      case Sucsess<void>():
        AppLogger.logger.i('Registration successful');
        emit(RegisterAuthSucsess());

      case FalierResponse<void>():
        AppLogger.logger.e('Registration failed: ${response.failure}');
        emit(RegisterAuthErorr(failure: response.failure));
    }
  }

  Future<void> checklogin() async {
    AppLogger.logger.i('Checking cached login status');

    await Future.delayed(const Duration(seconds: 3));

    final isloged = await _cachingUser();

    AppLogger.logger.i(
      'Cached login status: ${isloged ? "Logged in" : "Not logged in"}',
    );

    emit(Checklogin(isloged: isloged));
  }

  String? selectedAvatarSeed;
  Future<void> generateAvatar(String seed) async {
    try {
      AppLogger.logger.i('Initializing avatar');

      selectedAvatarSeed = seed;

      emit(Avatarloding());

      final avatar = _avatarUsecase(seed);

      AppLogger.logger.i('Avatar generated successfully');

      emit(Avatarsucsess(avatar: avatar));
    } catch (e, stackTrace) {
      AppLogger.logger.e(
        'Failed to generate avatar',
        error: e,
        stackTrace: stackTrace,
      );

      emit(AvatarFailure(erorr: e.toString()));
    }
  }
}
