import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? lastError;

  Future<User?> signUp(String email, String password) async {
    try {
      lastError = null;

      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result.user;
    } on FirebaseAuthException catch (e) {
      lastError = e.message ?? e.code;
      print('Sign up error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      lastError = e.toString();
      print('Sign up error: $e');
      return null;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      lastError = null;

      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result.user;
    } on FirebaseAuthException catch (e) {
      lastError = e.message ?? e.code;
      print('Sign in error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      lastError = e.toString();
      print('Sign in error: $e');
      return null;
    }
  }

  Future<User?> signInWithGoogle() async {
  try {
    lastError = null;

    await GoogleSignIn.instance.initialize(
      serverClientId: '819646547987-k2h3sk83trk4m9kf1bmovr1onlqak653.apps.googleusercontent.com',
    );

    final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    UserCredential result =
        await _auth.signInWithCredential(credential);

    return result.user;
  } catch (e) {
    lastError = e.toString();
    print('Google sign in error: $e');
    return null;
  }
}

  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}

    await _auth.signOut();
  }
}