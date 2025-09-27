import 'package:firebase_auth/firebase_auth.dart';
import 'package:laza_ecommerce/DB/firebase/Usersmodel.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Sign Up
  Future<AppUser> signUp({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      print('Creating user with email: $email');
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 30));
      print('User created successfully');

      // Update displayName
      await userCredential.user?.updateDisplayName(username);
      print('Display name updated to: $username');

      return AppUser(
        email: email,
        username: username,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.code} - ${e.message}');
      throw Exception(e.message ?? 'Sign up failed');
    } catch (e) {
      print('General Error: $e');
      throw Exception('Sign up failed: $e');
    }
  }

  // Sign In
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      print('Signing in with email: $email');
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 30));
      print('Sign in successful');

      final firebaseUser = userCredential.user;
      if (firebaseUser != null) {
        String username = firebaseUser.displayName ?? "";
        print('User displayName: $username');

        return AppUser(
          email: firebaseUser.email ?? "",
          username: username,
          password: password,
        );
      } else {
        throw Exception("No user found");
      }
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.code} - ${e.message}');
      throw Exception(e.message ?? 'Sign in failed');
    } catch (e) {
      print('General Error: $e');
      throw Exception('Sign in failed: $e');
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // Current User
  Future<AppUser?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user != null) {
      return AppUser(
        email: user.email ?? "",
        username: user.displayName ?? "",
        password: "", 
      );
    }
    return null;
  }
}
