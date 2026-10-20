
import 'package:firebase_auth/firebase_auth.dart';

abstract class Failure {
  final String errorMessage;
  final String errorCode;

  Failure({
    required this.errorMessage,
    required this.errorCode,
  });

  @override
  String toString() => errorMessage;

  static Failure handleError(dynamic e) {
    if (e is Failure) {
      return e;
    }

    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'email-already-in-use':
          return AuthError(
            errorMessage: 'This email is already registered',
            errorCode: e.code,
          );

        case 'invalid-email':
          return AuthError(
            errorMessage: 'Invalid email address',
            errorCode: e.code,
          );

        case 'weak-password':
          return AuthError(
            errorMessage: 'Password is too weak',
            errorCode: e.code,
          );

        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return AuthError(
            errorMessage: 'Invalid email or password',
            errorCode: e.code,
          );

        case 'user-disabled':
          return AuthError(
            errorMessage: 'This account has been disabled',
            errorCode: e.code,
          );

        case 'too-many-requests':
          return AuthError(
            errorMessage: 'Too many attempts. Please try again later',
            errorCode: e.code,
          );

        case 'network-request-failed':
          return NetworkError(
            errorMessage: 'Network error, please try again',
            errorCode: e.code,
          );

        default:
          return AuthError(
            errorMessage: e.message ?? 'Authentication failed',
            errorCode: e.code,
          );
      }
    }

    if (e is FirebaseException) {
      return FirebaseError(
        errorMessage: e.message ?? 'Firebase operation failed',
        errorCode: e.code,
      );
    }

    return FailureModel(
      errorMessage: 'Something went wrong',
      errorCode: 'UNKNOWN',
    );
  }
}

class AuthError extends Failure {
  AuthError({
    required super.errorMessage,
    required super.errorCode,
  });
}

class NetworkError extends Failure {
  NetworkError({
    required super.errorMessage,
    required super.errorCode,
  });
}

class FirebaseError extends Failure {
  FirebaseError({
    required super.errorMessage,
    required super.errorCode,
  });
}

class FailureModel extends Failure {
  FailureModel({
    required super.errorMessage,
    required super.errorCode,
  });
}