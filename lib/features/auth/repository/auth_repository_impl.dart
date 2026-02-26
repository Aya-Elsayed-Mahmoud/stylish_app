import 'package:firebase_auth/firebase_auth.dart';

import '../data/datasource/auth_remote_datasource.dart';
import '../domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<void> login({required String email, required String password}) {
    return remote.login(email: email, password: password);
  }

  @override
  Future<void> register({required String email, required String password}) {
    return remote.register(email: email, password: password);
  }

  @override
  Future<void> resetPassword(String email) {
    return remote.resetPassword(email);
  }

  @override
  Future<UserCredential?> signInWithGoogle() {
    return remote.signInWithGoogle();
  }

  @override
  Future<void> logout() {
    return remote.logout();
  }
}
