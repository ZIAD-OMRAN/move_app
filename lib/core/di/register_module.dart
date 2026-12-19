import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../network/dio_factory.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => DioFactory.getdio();
}