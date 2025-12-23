import '../repositories/auth_repository.dart';

class ValidateLoginUseCase {
  final AuthRepository repository;

  ValidateLoginUseCase(this.repository);

  bool call({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return repository.validateLogin(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
  }
}
