import 'package:firebase_auth/firebase_auth.dart' as fa;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthState extends ChangeNotifier {
  final _auth = fa.FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  fa.User? _user;
  String? _role;
  bool _isReady = false;

  fa.User? get user => _user;
  String? get role => _role;
  bool get isReady => _isReady;

  Future<void> bootstrap() async {
    _auth.userChanges().listen((u) async {
      _user = u;
      if (u != null) {
        final doc = await _db.doc('users/${u.uid}').get();
        _role = (doc.data() ?? const {})['role'] as String? ?? 'athlete';
      } else {
        _role = null;
      }
      _isReady = true;
      notifyListeners();
    });
  }
}
