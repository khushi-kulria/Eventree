import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // EMAIL / PASSWORD LOGIN
  Future<User?> signInWithEmail(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }

  // GOOGLE SIGN-IN (WORKS ON WEB + ANDROID)
  Future<User?> signInWithGoogle() async {
    final GoogleAuthProvider googleProvider = GoogleAuthProvider();

    googleProvider.setCustomParameters({
      'prompt': 'select_account',
    });

    final UserCredential result =
    await _auth.signInWithPopup(googleProvider);

    return result.user;
  }

  // LOGOUT
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
