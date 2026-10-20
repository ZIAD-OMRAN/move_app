import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/network/filauer.dart';
import 'package:move_app/core/network/response.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';
import 'package:move_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:move_app/features/auth/domain/usecases/register_usecase.dart';

part 'auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  final LoginUsecase _loginUsecase;
  final RegisterUsecase _register;
  AuthCubit({required this._loginUsecase, required this._register})
    : super(AuthInitial());
  Future<void> login(String emial, String password) async {
    emit(Authloading());
    final respons = await _loginUsecase(emial: emial, password: password);
    switch (respons) {
      case Sucsess():
        emit(AuthSucsess());
      case FalierResponse():
        emit(AuthErorr(failure: respons.failure));
    }
  }

  Future<void> register(
    UserEntity user,
    String password,
    String repassword,
    String email,
  ) async {
    emit(Authloading());
    final respons = await _register(
      email: email,
      password: password,
      repassword: password,
      user: user,
    );
    switch (respons) {
      case Sucsess<void>():
        emit(RegisterAuthSucsess());

      case FalierResponse<void>():
        emit(RegisterAuthErorr(failure: respons.failure));
    }
  }
}
