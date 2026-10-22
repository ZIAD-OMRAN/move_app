import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/core/appconstant.dart';

abstract class Cachingsource {
  Future<String?> readChachingUser();
  Future<void> writeChachingUser(String? uid);
}

@LazySingleton(as: Cachingsource)
class CachingData implements Cachingsource {
  final storage = FlutterSecureStorage(aOptions: AndroidOptions());
  @override
  Future<String?> readChachingUser() async {
    String? usercache = await storage.read(key: Appconstant.userCache);
    return usercache;
  }

  @override
  Future<void> writeChachingUser(String? uid) async {
    await storage.write(key: Appconstant.userCache, value: uid);
  }
}
