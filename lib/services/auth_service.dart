import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  User? get currentUser =>
      _auth.currentUser;

  Stream<User?> get authStateChanges =>
      _auth.authStateChanges();

  // REGISTER
  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {

    try {

      return await _auth
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

    } on FirebaseAuthException catch (e) {

      throw Exception(
        e.message ?? "Registration failed.",
      );
    }
  }

  // LOGIN
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {

    try {

      return await _auth
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

    } on FirebaseAuthException catch (e) {

      throw Exception(
        e.message ?? "Login failed.",
      );
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }
}