import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../shared/models/user_profile.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/constants/app_constants.dart';

class AuthRepositoryImpl implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl(
    this._firebaseAuth,
    this._firestore,
    dynamic googleSignIn,
  );

  @override
  Stream<UserProfile?> get userProfile {
    return _firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return fetchUserProfile(user.uid);
    });
  }

  @override
  Future<void> signInWithEmail(
    String email,
    String password,
  ) async {
    await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signUpWithEmail(
    String email,
    String password,
    String fullName,
  ) async {
    final userCredential =
        await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = userCredential.user;

    if (user == null) {
      throw Exception('Failed to create user.');
    }

    final profile = UserProfile(
      uid: user.uid,
      fullName: fullName,
      email: email,
      createdAt: DateTime.now(),
      onboardingComplete: false,
      plan: 'free',
    );

    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(user.uid)
        .set({
      ...profile.toJson(),

      // Force Firestore Timestamps
      'createdAt': Timestamp.fromDate(profile.createdAt),

      if (profile.lastLogin != null)
        'lastLogin': Timestamp.fromDate(profile.lastLogin!),
    });
  }

  @override
  Future<void> signInWithGoogle() async {
    throw UnimplementedError(
      'Google Sign-In disabled until web fix is completed',
    );
  }

  @override
  Future<void> sendPasswordResetEmail(
    String email,
  ) async {
    await _firebaseAuth.sendPasswordResetEmail(
      email: email,
    );
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<UserProfile?> fetchUserProfile(
    String uid,
  ) async {
    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(uid)
        .get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return UserProfile.fromJson(doc.data()!);
  }
}