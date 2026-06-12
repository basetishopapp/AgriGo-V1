import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/di/service_locator.dart';
import '../controllers/auth_controller.dart';

///
/// AUTH CONTROLLER PROVIDER
///
final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return getIt<AuthController>();
});

///
/// STREAM OF AUTH STATE (REAL FIREBASE USER)
///
final authStateProvider = StreamProvider<User?>((ref) {
  final auth = getIt<FirebaseAuth>();
  return auth.authStateChanges();
});

///
/// CURRENT USER (SYNCHRONOUS ACCESS WRAPPER)
///
final authUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authStateProvider);

  return authState.maybeWhen(
    data: (user) => user,
    orElse: () => null,
  );
});
