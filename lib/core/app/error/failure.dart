import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Failure class used to handle different types of errors in a unified way.
class Failure {
  final String type;
  final String? statusMessage;
  final StackTrace? stackTrace;

  Failure({
    required this.type,
    this.statusMessage,
    this.stackTrace,
  });

  /// Factory constructor for custom errors
  factory Failure.custom({
    required String type,
    String? statusMessage,
  }) {
    return Failure(
      type: type,
      statusMessage: statusMessage ?? '',
    );
  }

  /// Convert FirebaseAuthException to readable Failure
  factory Failure.fromFirebaseAuth(FirebaseAuthException e) {
    String message;
    switch (e.code) {
      case 'invalid-email':
        message = 'The email address is not valid.';
        break;
      case 'user-disabled':
        message = 'This user has been disabled.';
        break;
      case 'user-not-found':
        message = 'No user found for this email.';
        break;
      case 'wrong-password':
        message = 'Incorrect password.';
        break;
      case 'email-already-in-use':
        message = 'This email is already in use.';
        break;
      case 'weak-password':
        message = 'The password provided is too weak.';
        break;
      case 'requires-recent-login':
        message = 'Please log in again to perform this action.';
        break;
      default:
        message = e.message ?? 'Authentication failed.';
    }

    return Failure(
      type: 'FirebaseAuthException',
      statusMessage: message,
    );
  }

  /// Convert Firebase Firestore exceptions
  factory Failure.fromFirestore(
      FirebaseException e, {
        String? customMessage,
      }) {
    return Failure(
      type: 'FirestoreException',
      statusMessage: customMessage ?? e.message ?? 'Database operation failed.',
    );
  }

  /// Convert Google Sign-In errors
  factory Failure.fromGoogleSignIn(dynamic e) {
    String message;

    if (e is GoogleSignInAccount) {
      message = 'Google Sign-In canceled by user.';
    } else if (e is FirebaseAuthException) {
      message = e.message ?? 'Google Sign-In failed.';
    } else {
      message = e.toString();
    }

    return Failure(
      type: 'GoogleSignIn',
      statusMessage: message,
    );
  }

  @override
  String toString() => 'Failure(type: $type, message: $statusMessage)';
}
