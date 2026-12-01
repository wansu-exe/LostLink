import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<String> _generateNextUserId() async {
    final snap = await _db.collection('users')
        .orderBy('user_id', descending: true).limit(1).get();
    if (snap.docs.isEmpty) return 'USR-001';
    final lastId = (snap.docs.first.data())['user_id'] as String;
    final lastNum = int.parse(lastId.split('-').last);
    final nextNum = (lastNum + 1).toString().padLeft(3, '0');
    return 'USR-$nextNum';
  }

  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email, password: password,
    );
    await cred.user!.updateDisplayName(name);

    final userId = await _generateNextUserId();
    // Doc ID = Firebase Auth uid (so AuthGate/role checks can look it up directly),
    // but we also store user_id in the matching USR-00x format for consistency
    // with your existing seed data and item/claim references.
    await _db.collection('users').doc(cred.user!.uid).set({
      'user_id': userId,
      'full_name': name,
      'email': email,
      'role': 'user',
      'is_active': true,
      'created_at': FieldValue.serverTimestamp(),
      'updated_at': FieldValue.serverTimestamp(),
      // password_hash intentionally omitted — Firebase Auth manages this securely
    });
    return cred;
  }

  Future<UserCredential> signIn({required String email, required String password}) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();
  Future<void> resetPassword(String email) => _auth.sendPasswordResetEmail(email: email);

  Future<Map<String, dynamic>?> getUserData(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    return doc.data();
  }

  Future<bool> isAdmin() async {
    if (currentUser == null) return false;
    final data = await getUserData(currentUser!.uid);
    return data?['role'] == 'admin';
  }
}