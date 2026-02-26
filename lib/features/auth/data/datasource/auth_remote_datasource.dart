import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void> login({required String email, required String password}) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      print("STEP 1: Initialize Google");
      await _googleSignIn.initialize();

      print("STEP 2: Authenticate with Google");
      final googleUser = await _googleSignIn.authenticate();

      if (googleUser == null) {
        print("User cancelled Google Sign-In");
        return null;
      }

      print("STEP 3: Get Google authentication tokens");
      final googleAuth = googleUser.authentication;

      print("ID TOKEN: ${googleAuth.idToken}");

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      print("STEP 4: Sign in with Firebase");
      final userCredential = await _auth.signInWithCredential(credential);

      print("SUCCESS: ${userCredential.user?.email}");

      return userCredential;
    } catch (e, stackTrace) {
      print(" GOOGLE SIGN-IN ERROR:");
      print(e);
      print(stackTrace);
      rethrow;
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
