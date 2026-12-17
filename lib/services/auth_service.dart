
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'google_sign_in_client.dart';

class AuthService {
  final FirebaseAuth? firebaseAuth;
  final GoogleSignInClient googleSignInClient;

  AuthService({
    this.firebaseAuth,
    GoogleSignInClient? googleSignInClient,
  }) : googleSignInClient =
            googleSignInClient ?? GoogleSignInClientImpl();

  FirebaseAuth get _auth => firebaseAuth ?? FirebaseAuth.instance;

  Future<UserCredential> login(String email, String password) async {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential> signInWithGoogle() async {
    if (kIsWeb) {
      final provider = GoogleAuthProvider();

      provider.addScope('email');
      provider.addScope('profile');

      provider.setCustomParameters({
        'prompt': 'select_account',
      });

      return _auth.signInWithPopup(provider);
    }

    await googleSignInClient.initialize();

    final googleUser = await googleSignInClient.authenticate();
    final googleAuth = googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    return _auth.signInWithCredential(credential);
  }

  Future<void> logout() async {
    await _auth.signOut();

    if (!kIsWeb) {
      await googleSignInClient.signOut();
    }
  }

  User? get currentUser => _auth.currentUser;
}
