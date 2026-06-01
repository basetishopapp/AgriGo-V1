import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../data/models/user_model.dart';
import '../../../core/constants/app_constants.dart';

class AuthRemoteDataSource {
  final fb.FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSource(this._auth, this._firestore);

  Future<UserModel> signInWithEmail(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final fb.User? fbUser = cred.user;
    if (fbUser == null) throw Exception('No user returned from Firebase');

    final doc = await _firestore.collection('users').doc(fbUser.uid).get();
    if (doc.exists) {
      final data = doc.data()!;
      return UserModel.fromMap({...data, 'uid': fbUser.uid});
    }

    // If user doc missing, create a minimal model
    final model = UserModel(
      uid: fbUser.uid,
      email: fbUser.email,
      fullName: fbUser.displayName,
      createdAt: DateTime.now(),
    );

    await _firestore.collection('users').doc(fbUser.uid).set(model.toMap());
    return model;
  }

  Future<UserModel> signUpWithEmail(String fullName, String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    final fb.User? fbUser = cred.user;
    if (fbUser == null) throw Exception('Failed to create user');

    final now = DateTime.now().toIso8601String();
    final userDoc = {
      'uid': fbUser.uid,
      'email': email,
      'fullName': fullName,
      'phone': null,
      'farmName': null,
      'profileImage': null,
      'createdAt': now,
      'updatedAt': now,
    };

    await _firestore.collection('users').doc(fbUser.uid).set(userDoc);

    return UserModel.fromMap(userDoc);
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<UserModel?> getCurrentUser() async {
    final fb.User? fbUser = _auth.currentUser;
    if (fbUser == null) return null;

    final doc = await _firestore.collection('users').doc(fbUser.uid).get();
    if (doc.exists) return UserModel.fromMap({...doc.data()!, 'uid': fbUser.uid});

    return UserModel(uid: fbUser.uid, email: fbUser.email, createdAt: DateTime.now());
  }

  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}
