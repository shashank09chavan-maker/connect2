import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  GoogleAuthService._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static Future<String?> signIn() async {
    // Initialize the plugin
    await _googleSignIn.initialize();

    // User signs in
    final GoogleSignInAccount googleUser =
        await _googleSignIn.authenticate();

    // Get Google auth tokens
    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    // Firebase credential
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Firebase sign in
    final userCredential =
        await _auth.signInWithCredential(credential);

    // Firebase ID token
    return await userCredential.user?.getIdToken();
  }

  static Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }
}