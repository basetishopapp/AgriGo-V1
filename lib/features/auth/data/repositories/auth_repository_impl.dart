import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../shared/models/user_profile.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/constants/app_constants.dart';

class AuthRepositoryImpl implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  AuthRepositoryImpl(this._firebaseAuth, this._firestore, this._googleSignIn);

  @override
  Stream<UserProfile?> get userProfile {
    return _firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return await fetchUserProfile(user.uid);
    });
  }

  @override
  Future<void> signInWithEmail(String email, String password) async {
    await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<void> signUpWithEmail(String email, String password, String fullName) async {
    final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);

    if (userCredential.user != null) {
      final profile = UserProfile(
        uid: userCredential.user!.uid,
        fullName: fullName,
        email: email,
        createdAt: DateTime.now(),
      );
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(profile.uid)
          .set(profile.toJson());
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    // Ensure the Google Sign-In plugin is initialized
    await _googleSignIn.initialize();
    // Authenticate the user using the new API
    final googleUser = await _googleSignIn.authenticate();
    if (googleUser == null) return;

    final googleAuth = await googleUser.authentication;
    final credential = firebase_auth.GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);

    if (userCredential.additionalUserInfo?.isNewUser ?? false) {
      final profile = UserProfile(
        uid: userCredential.user!.uid,
        fullName: userCredential.user!.displayName ?? 'Farmer',
        email: userCredential.user!.email ?? '',
        createdAt: DateTime.now(),
      );
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(profile.uid)
          .set(profile.toJson());
    }
  }

  @override
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<UserProfile?> fetchUserProfile(String uid) async {
    final doc = await _firestore.collection(AppConstants.usersCollection).doc(uid).get();
    if (doc.exists) {
      return UserProfile.fromJson(doc.data()!);
    }
    return null;
  }
}
