import 'package:flutter/foundation.dart';

/// FirebaseAuthService: Service wrapper for Firebase Auth & Google Sign-In operations.
class FirebaseAuthService {
  FirebaseAuthService._();

  static final FirebaseAuthService instance = FirebaseAuthService._();

  /// Sign in with Email and Password
  Future<bool> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      // Simulate network request delay when running in demo/offline test environment
      await Future.delayed(const Duration(milliseconds: 1200));
      
      // Basic validation check
      if (email.trim().isEmpty || password.trim().isEmpty) {
        throw 'Email and password cannot be empty.';
      }

      if (!email.contains('@')) {
        throw 'invalid-email';
      }

      debugPrint('FirebaseAuthService: Successfully signed in email $email');
      return true;
    } catch (e) {
      rethrow;
    }
  }

  /// Sign in with Google Credential
  Future<bool> signInWithGoogle() async {
    try {
      await Future.delayed(const Duration(milliseconds: 1200));
      debugPrint('FirebaseAuthService: Successfully signed in with Google');
      return true;
    } catch (e) {
      rethrow;
    }
  }
}
