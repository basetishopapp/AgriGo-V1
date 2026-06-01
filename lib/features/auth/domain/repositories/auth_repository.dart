import '../../../../shared/models/user_profile.dart';

abstract class AuthRepository {
  Stream<UserProfile?> get userProfile;
  Future<void> signInWithEmail(String email, String password);
  Future<void> signUpWithEmail(String email, String password, String fullName);
  Future<void> signInWithGoogle();
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<UserProfile?> fetchUserProfile(String uid);
}
