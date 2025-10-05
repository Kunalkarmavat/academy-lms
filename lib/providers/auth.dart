import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

class Auth with ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  User? _user;

  Auth() {
    // Listen to auth state changes
    _firebaseAuth.authStateChanges().listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  /// Current logged in user
  User? get user => _user;

  /// Whether user is logged in
  bool get isAuth => _user != null;

  /// Register a new user with email & password
  Future<void> signUp(String email, String password) async {
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  /// Login with email & password
  Future<void> login(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

//   /// Login with Google
//   Future<void> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//       if (googleUser == null) return; // User cancelled login

//       final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       await _firebaseAuth.signInWithCredential(credential);
//     } on FirebaseAuthException catch (e) {
//       throw Exception(e.message);
//     }
//   }

//   /// Reset password via email
//   Future<void> resetPassword(String email) async {
//     try {
//       await _firebaseAuth.sendPasswordResetEmail(email: email);
//     } on FirebaseAuthException catch (e) {
//       throw Exception(e.message);
//     }
//   }

//   /// Logout (email or Google)
//   Future<void> logout() async {
//     if (GoogleSignIn().currentUser != null) {
//       await GoogleSignIn().signOut();
//     }
//     await _firebaseAuth.signOut();
//   }
}
