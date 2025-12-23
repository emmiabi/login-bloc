class LoginState {
  final bool isButtonEnabled;
  final bool isSuccess;
  final String? error;

  LoginState({
    required this.isButtonEnabled,
    this.isSuccess = false,
    this.error,
  });

  factory LoginState.initial() {
    return LoginState(isButtonEnabled: false);
  }

  LoginState copyWith({
    bool? isButtonEnabled,
    bool? isSuccess,
    String? error,
  }) {
    return LoginState(
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
    );
  }
}
