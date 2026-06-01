import '../../data/models/user_model.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;
  SignupUseCase(this.repository);

  Future<void> call(String fullName, String email, String password) async {
    await repository.signUpWithEmail(email, password, fullName);
  }
}
