import 'package:move_app/features/auth/data/models/user_model.dart';
import 'package:move_app/features/auth/domain/entities/user_entity.dart';

extension UserEntityMapper on UserEntity {
  Usermodel toModel({required String email, String? uid}) {
    return Usermodel(
      name: name,
      phone: phone,
      avatar: avatar,
      email: email,
      uid: uid,
    );
  }
}
