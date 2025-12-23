abstract class AuthRepository {
  bool validateLogin({
    required String name,
    required String email,
    required String phone,
    required String password,
  });
}
