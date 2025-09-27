import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/DB/firebase/auth_repository.dart';
import 'package:laza_ecommerce/features/cubit/states.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(AuthInitial());

  // Sign Up
  Future<void> signUp({
    required String email,
    required String password,
    required String username,
  }) async {
    print('Starting sign up for: $email, username: $username');
    emit(AuthLoading());
    try {
      final user = await authRepository.signUp(
        email: email,
        password: password,
        username: username,
      );
      print('Sign up successful: ${user.email}, ${user.username}');
      emit(AuthAuthenticated(user));
    } catch (e) {
      print('Sign up error: $e');
      emit(AuthError(e.toString()));
    }
  }

  // Sign In
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    print('Starting sign in for: $email');
    emit(AuthLoading());
    try {
      final user = await authRepository.signIn(
        email: email,
        password: password,
      );
      print('Sign in successful: ${user.email}, ${user.username}');
      emit(AuthAuthenticated(user));
    } catch (e) {
      print('Sign in error: $e');
      emit(AuthError(e.toString()));
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await authRepository.signOut();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // Check Current User
  Future<void> checkAuthStatus() async {
    try {
      final user = await authRepository.getCurrentUser();
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }
}
