import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  bool validateLogin({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return name.isNotEmpty &&
        email.contains("@") &&
        phone.length == 10 &&
        password.length >= 7;
  }
}
