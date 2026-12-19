import 'package:dio/dio.dart';
import 'package:move_app/core/api_constants/api_const.dart';

class DioFactory {
  static Dio getdio() {
    return Dio(
      BaseOptions(
        baseUrl: ApiConst.base,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
  }
}
