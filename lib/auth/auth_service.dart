import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Try this specific initialization
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // 1. Sign out first to ensure the account picker always appears
      await _googleSignIn.signOut();

      // 2. Trigger the flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) return null;

      // 3. Obtain auth details
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // 4. Create credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 5. Sign in to Firebase
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      print("Final Auth Error Check: $e");
      return null;
    }
  }
}