import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<void> login({required String email, required String password});

  Future<void> register({required String email, required String password});

  Future<void> resetPassword(String email);

  Future<UserCredential?> signInWithGoogle();

  Future<void> logout();
}
