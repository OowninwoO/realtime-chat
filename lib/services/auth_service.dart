import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract final class AuthService {
  static final _firebaseAuth = FirebaseAuth.instance;
  static final _googleSignIn = GoogleSignIn.instance;

  static User? get currentUser => _firebaseAuth.currentUser;

  static Future<String?> get idToken async => await currentUser?.getIdToken();

  static Future<void> initialize({String? clientId}) {
    return _googleSignIn.initialize(clientId: clientId);
  }

  static Future<void> signInWithGoogle() async {
    final account = await _googleSignIn.authenticate();
    final token = account.authentication.idToken;
    if (token == null || token.isEmpty) {
      throw StateError('Google ID token missing');
    }

    await _firebaseAuth.signInWithCredential(
      GoogleAuthProvider.credential(idToken: token),
    );
  }

  static Future<void> signOut() async {
    await Future.wait<void>([_googleSignIn.signOut(), _firebaseAuth.signOut()]);
  }
}
