import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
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

  static Future<Usermodel?> _getuserinfo(String uid) async {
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

  @override
  Future<Usermodel?> loginWithGoogle() async {
    final googleUser = await GoogleSignIn.instance.authenticate();

    final googleAuth = googleUser.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      throw Exception('Google ID Token is missing');
    }

    final credential = GoogleAuthProvider.credential(idToken: idToken);

    final userCredential = await FirebaseAuth.instance.signInWithCredential(
      credential,
    );

    final firebaseUser = userCredential.user;

    if (firebaseUser == null) {
      return null;
    }

    final existingUser = await _getuserinfo(firebaseUser.uid);

    if (existingUser != null) {
      return existingUser;
    }

    final newUser = Usermodel(
      uid: firebaseUser.uid,
      email: firebaseUser.email,
      name: firebaseUser.displayName ?? '',
      phone: firebaseUser.phoneNumber ?? '',
      avatar: 'google_${firebaseUser.uid}',
    );

    await _adduserinfo(newUser);

    return newUser;
  }
}
