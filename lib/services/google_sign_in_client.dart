
import 'package:google_sign_in/google_sign_in.dart';

abstract class GoogleSignInClient {
  Future<void> initialize();

  Future<GoogleSignInAccount> authenticate();

  Future<void> signOut();
}

class GoogleSignInClientImpl implements GoogleSignInClient {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  @override
  Future<void> initialize() {
    return _googleSignIn.initialize();
  }

  @override
  Future<GoogleSignInAccount> authenticate() async {
    return _googleSignIn.authenticate();
  }

  @override
  Future<void> signOut() {
    return _googleSignIn.signOut();
  }
}
