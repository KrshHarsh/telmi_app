import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthentication {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signUpWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        code: e.code,
        message: _mapSignupErrorToMessage(e.code),
      );
    } catch (e) {
      throw Exception("Unexpected error occurred during sign up.");
    }
  }

  Future<User?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        code: e.code,
        message: _mapSigninErrorToMessage(e.code),
      );
    } catch (e) {
      throw Exception("Unexpected error occurred during sign in.");
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        code: e.code,
        message: _mapForgotPasswordErrorToMessage(e.code),
      );
    } catch (e) {
      throw Exception("Unexpected error occurred during password reset.");
    }
  }

  // Helpers to convert error codes to user-friendly messages
  String _mapSignupErrorToMessage(String code) {
    switch (code) {
      case 'email-already-in-use':
        return "This email is already registered.";
      case 'invalid-email':
        return "The email address is not valid.";
      case 'operation-not-allowed':
        return "Email/password sign-up is not enabled.";
      case 'weak-password':
        return "Password is too weak. Try a stronger one.";
      default:
        return "Failed to sign up. Please try again.";
    }
  }

  String _mapSigninErrorToMessage(String code) {
    log("Code is ${code}");

    switch (code) {
      case 'user-not-found':
        return "No account found for this email.";
      case 'wrong-password':
        return "Incorrect password.";
      case 'invalid-credential':
        return 'Incorrect email or password';
      case 'invalid-email':
        return "Invalid email address.";
      case 'user-disabled':
        return "This account has been disabled.";
      case 'too-many-requests':
        return "Too many login attempts. Try again later.";
      default:
        return "Failed to sign in. Please try again.";
    }
  }

  String _mapForgotPasswordErrorToMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return "No user found with this email.";
      case 'invalid-email':
        return "Invalid email address.";
      default:
        return "Could not send password reset email.";
    }
  }
}
