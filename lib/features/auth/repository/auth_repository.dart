import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {

  final FirebaseAuth _auth = FirebaseAuth.instance;


  Future<User?> register(
      String email,
      String password,
      ) async {

    final result =
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return result.user;
  }


  Future<User?> login(
      String email,
      String password,
      ) async {

    final result =
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return result.user;
  }


  Future<void> logout() async {
    await _auth.signOut();
  }


  Future<void> resetPassword(String email) async {

    await _auth.sendPasswordResetEmail(
      email: email,
    );

  }


  Stream<User?> authStateChanges(){

    return _auth.authStateChanges();

  }

}