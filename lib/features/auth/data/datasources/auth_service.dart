import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:move_app/features/auth/data/datasources/auth_source.dart';
import 'package:move_app/features/auth/data/models/user_model.dart';

@LazySingleton(as: Authsource)
class AuthService implements Authsource {
  static CollectionReference<Usermodel> _getusercollection() {
    CollectionReference<Usermodel> user = FirebaseFirestore.instance
        .collection('users')
        .withConverter(
          fromFirestore: (snapshot, options) =>
              Usermodel.fromJson(snapshot.data()!),
          toFirestore: (value, options) => value.toJson(),
        );
    return user;
  }

  static Future<void> _adduserinfo(Usermodel user) async {
    CollectionReference<Usermodel> userCollection = _getusercollection();
    DocumentReference<Usermodel> doc = userCollection.doc(user.uid);
    await doc.set(user);
  }

  static Future _getuserinfo(String uid) async {
    CollectionReference<Usermodel> userCollection = _getusercollection();
    DocumentSnapshot<Usermodel> doc = await userCollection.doc(uid).get();
    Usermodel? user = doc.data();
    return user;
  }

  @override
  Future<dynamic> register(Usermodel user, String password) async {
    final credintail = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: user.email!, password: password);
    user.uid = credintail.user!.uid;
    await _adduserinfo(user);
  }

  @override
  Future<Usermodel?> login(String email, String password) async {
    final credintail = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    Usermodel? user = await _getuserinfo(credintail.user!.uid);
    return user;
  }
}
