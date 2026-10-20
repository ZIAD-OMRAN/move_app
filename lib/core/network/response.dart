import 'package:move_app/core/network/filauer.dart';

sealed class Respons<T> {}

class Sucsess<T> extends Respons<T> {
  final T data;

  Sucsess(this.data);
}

class FalierResponse<T> extends Respons<T> {
  final Failure failure;
  FalierResponse({required this.failure});
}
