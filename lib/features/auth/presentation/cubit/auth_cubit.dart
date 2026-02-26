import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stylish_app/features/auth/presentation/cubit/auth_state.dart';

import '../../domain/repository/auth_repository.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    if (email.isEmpty || !_isValidEmail(email)) {
      emit(AuthError('The email address format is invalid.'));
      return;
    }

    if (password.isEmpty) {
      emit(AuthError('Password cannot be empty.'));
      return;
    }

    emit(AuthLoading());

    try {
      await repository.login(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(_handleError(e)));
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || !_isValidEmail(email)) {
      emit(AuthError('The email address format is invalid.'));
      return;
    }

    if (password.length < 6) {
      emit(AuthError('Password must be at least 6 characters.'));
      return;
    }

    emit(AuthLoading());

    try {
      await repository.register(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(_handleError(e)));
    }
  }

  Future<void> resetPassword({required String email}) async {
    if (email.isEmpty || !_isValidEmail(email)) {
      emit(AuthError('The email address format is invalid.'));
      return;
    }

    emit(AuthLoading());

    try {
      await repository.resetPassword(email);
      emit(AuthPasswordResetSuccess());
    } catch (e) {
      emit(AuthError(_handleError(e)));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());

    try {
      final result = await repository.signInWithGoogle();

      if (result != null) {
        emit(AuthSuccess());
      } else {
        emit(AuthInitial());
      }
    } catch (e) {
      emit(AuthError('Google sign-in failed. Please try again.'));
    }
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  String _handleError(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-credential':
          return 'Invalid email or password. Please try again.';
        case 'invalid-email':
          return 'The email address format is invalid.';
        case 'user-not-found':
          return 'No account found with this email.';
        case 'wrong-password':
          return 'Incorrect password. Please try again.';
        case 'email-already-in-use':
          return 'This email is already registered.';
        case 'weak-password':
          return 'Password must be at least 6 characters.';
        case 'network-request-failed':
          return 'Please check your internet connection.';
        default:
          return 'Authentication failed. Please try again.';
      }
    }
    return 'Something went wrong. Please try again.';
  }

  void resetState() {
    emit(AuthInitial());
  }
}
