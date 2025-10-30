import 'package:firebase_auth/firebase_auth.dart' as fa;
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthRepository {
  final _auth = fa.FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<fa.UserCredential> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  Future<fa.UserCredential> register(
    String email,
    String password, {
    String? displayName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user!.updateDisplayName(displayName);
    await _db.doc('users/${cred.user!.uid}').set({
      'uid': cred.user!.uid,
      'email': email,
      'displayName': displayName,
      'role': 'athlete',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return cred;
  }

  Future<void> signOut() => _auth.signOut();
}
