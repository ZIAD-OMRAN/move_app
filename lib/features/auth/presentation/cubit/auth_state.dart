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
 


}
class RegisterAuthErorr extends AuthState {
  final Failure failure;

  RegisterAuthErorr({required this.failure});
}

class RegisterAuthSucsess extends AuthState {
 


}
