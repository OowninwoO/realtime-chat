import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:realtime_chat/utils/logger_util.dart';

final _firebaseAuth = FirebaseAuth.instance;
final _googleSignIn = GoogleSignIn.instance;

final userMeProvider = StreamProvider<User?>(
  (ref) => _firebaseAuth.authStateChanges(),
);

Future<void> signInWithGoogle() async {
  final account = await _googleSignIn.authenticate();
  final token = account.authentication.idToken;
  if (token == null) throw StateError('Google ID token missing');

  await _firebaseAuth.signInWithCredential(
    GoogleAuthProvider.credential(idToken: token),
  );
}

Future<void> signOut() async {
  try {
    await Future.wait<void>([_googleSignIn.signOut(), _firebaseAuth.signOut()]);
  } catch (e) {
    LoggerUtil.e('로그아웃 실패', error: e);
  }
}
