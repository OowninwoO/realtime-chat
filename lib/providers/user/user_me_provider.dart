import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

final userMeProvider = StreamProvider<User?>(
  (ref) => FirebaseAuth.instance.authStateChanges(),
);

Future<void> signInWithGoogle() async {
  final account = await GoogleSignIn.instance.authenticate();
  final token = account.authentication.idToken;
  if (token == null) throw StateError('Google ID token missing');

  await FirebaseAuth.instance.signInWithCredential(
    GoogleAuthProvider.credential(idToken: token),
  );
}

Future<void> signOut() async {
  try {
    await Future.wait<void>([
      GoogleSignIn.instance.signOut(),
      FirebaseAuth.instance.signOut(),
    ]);
  } catch (e) {
    debugPrint('로그아웃 실패: $e');
  }
}
