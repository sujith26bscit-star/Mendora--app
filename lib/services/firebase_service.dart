import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  FirebaseService._();

  static final FirebaseService instance = FirebaseService._();

  bool _initialized = false;

  bool get isInitialized => _initialized;

  FirebaseAuth get auth => FirebaseAuth.instance;
  FirebaseFirestore get firestore => FirebaseFirestore.instance;
  FirebaseStorage get storage => FirebaseStorage.instance;

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      await Firebase.initializeApp();
      _initialized = true;
    } catch (_) {
      // Allows running UI/tests before google-services.json is configured.
      _initialized = false;
    }
  }

  Future<String?> uploadProfileAvatar({
    required String uid,
    required Uint8List bytes,
    String extension = 'jpg',
  }) async {
    try {
      final ref = storage.ref().child('avatars/$uid.$extension');
      await ref.putData(bytes);
      final url = await ref.getDownloadURL();
      await firestore.collection('users').doc(uid).set(
        {'photoUrl': url, 'updatedAt': FieldValue.serverTimestamp()},
        SetOptions(merge: true),
      );
      return url;
    } catch (_) {
      return null;
    }
  }

  Future<String?> uploadRepairImage({
    required String recommendationId,
    required Uint8List bytes,
    String extension = 'jpg',
  }) async {
    try {
      final ref = storage
          .ref()
          .child('repairs/$recommendationId/cover.$extension');
      await ref.putData(bytes);
      return await ref.getDownloadURL();
    } catch (_) {
      return null;
    }
  }
}
