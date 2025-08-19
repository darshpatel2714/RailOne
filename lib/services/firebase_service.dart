import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseService {
  static bool _initialized = false;

  static Future<void> ensureInitialized() async {
    if (_initialized) return;
    try {
      await Firebase.initializeApp();
      _initialized = true;
    } catch (_) {
      // Running without Firebase config; keep stubs functional.
      _initialized = false;
    }
  }

  static FirebaseAuth? get auth => _initialized ? FirebaseAuth.instance : null;
  static FirebaseFirestore? get db => _initialized ? FirebaseFirestore.instance : null;

  static Future<UserCredential?> signInWithEmail(String email, String password) async {
    await ensureInitialized();
    if (auth == null) return null;
    return auth!.signInWithEmailAndPassword(email: email, password: password);
  }

  static Future<UserCredential?> signUpWithEmail(String email, String password) async {
    await ensureInitialized();
    if (auth == null) return null;
    return auth!.createUserWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> signOut() async {
    await ensureInitialized();
    if (auth == null) return;
    await auth!.signOut();
  }

  static Future<void> createBooking(String uid, Map<String, dynamic> booking) async {
    await ensureInitialized();
    if (db == null) return;
    await db!.collection('bookings').add({
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
      ...booking,
    });
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> walletStream(String uid) {
    return db!
        .collection('wallets')
        .doc(uid)
        .collection('transactions')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}