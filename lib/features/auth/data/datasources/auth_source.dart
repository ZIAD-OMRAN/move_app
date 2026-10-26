import 'package:move_app/features/auth/data/models/user_model.dart';

abstract class Authsource {
  Future<Usermodel?> login(String email, String password);
  Future<void> register(Usermodel user, String password);
  Future<Usermodel?> loginWithGoogle();
}
