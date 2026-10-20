import 'package:move_app/features/auth/domain/entities/user_entity.dart';

class Usermodel extends UserEntity {
  String? email;
  String? uid;

  Usermodel({
    this.uid,
    required super.name,
    required super.phone,
    required super.avatar,
     this.email,
  });

  // Convert JSON/Map to Usermodel
  factory Usermodel.fromJson(Map<String, dynamic> json) {
    return Usermodel(
      name: json['name'] as String,
      phone: json['phone'] as String,
      avatar: json['avatar'] as String,
      email: json['email'] as String,

      uid: json['uid'] as String,
    );
  }

  // Convert Usermodel to JSON/Map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'avatar': avatar,
      'email': email,

      'uid': uid,
    };
  }
}
