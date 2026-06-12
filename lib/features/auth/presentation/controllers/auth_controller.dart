import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

enum AuthStatus { unknown, authenticated, unauthenticated, loading, error }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? message;

  AuthState({
    required this.status,
    this.user,
    this.message,
  });

  factory AuthState.initial() =>
      AuthState(status: AuthStatus.unknown);

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? message,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: message ?? this.message,
    );
  }
}

class AuthController extends StateNotifier<AuthState> {
  final LoginUseCase _login;
  final SignupUseCase _signup;
  final LogoutUseCase _logout;

  AuthController(this._login, this._signup, this._logout)
      : super(AuthState.initial());

  Future<void> login(String email, String password) async {
    state = AuthState(status: AuthStatus.loading);

    try {
      await _login.call(email, password);
      state = AuthState(status: AuthStatus.authenticated);
    } catch (e) {
      state =
          AuthState(status: AuthStatus.error, message: e.toString());
    }
  }

  Future<void> signup(
      String fullName, String email, String password) async {
    state = AuthState(status: AuthStatus.loading);

    try {
      await _signup.call(fullName, email, password);
      state = AuthState(status: AuthStatus.authenticated);
    } catch (e) {
      state =
          AuthState(status: AuthStatus.error, message: e.toString());
    }
  }

  Future<void> logout() async {
    state = AuthState(status: AuthStatus.loading);

    try {
      await _logout.call();
      state = AuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      state =
          AuthState(status: AuthStatus.error, message: e.toString());
    }
  }
}