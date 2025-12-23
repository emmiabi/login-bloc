abstract class LoginEvent {}

class LoginTextChanged extends LoginEvent {
  final String name;
  final String email;
  final String phone;
  final String password;

  LoginTextChanged({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });
}

class LoginSubmitted extends LoginEvent {}
