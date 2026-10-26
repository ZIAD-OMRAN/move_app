part of 'auth_cubit.dart';

abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {}

class Authloading extends AuthState {}

class AuthErorr extends AuthState {
  final Failure failure;

  AuthErorr({required this.failure});
}

class AuthSucsess extends AuthState {
  final UserEntity user;

  AuthSucsess({required this.user});
}

class RegisterAuthErorr extends AuthState {
  final Failure failure;

  RegisterAuthErorr({required this.failure});
}

class RegisterAuthSucsess extends AuthState {

  
}

class Checklogin extends AuthState {
  final bool isloged;

  Checklogin({required this.isloged});
}

class Avatarloding extends AuthState {}

class AvatarFailure extends AuthState {
  final String erorr;

  AvatarFailure({required this.erorr});

}

class Avatarsucsess extends AuthState {
  final Avatar avatar;

  Avatarsucsess({required this.avatar});
}
