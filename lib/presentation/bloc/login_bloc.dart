import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/validate_login_usecase.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final ValidateLoginUseCase validateLoginUseCase;

  String name = "", email = "", phone = "", password = "";

  LoginBloc(this.validateLoginUseCase) : super(LoginState.initial()) {
    on<LoginTextChanged>((event, emit) {
      name = event.name;
      email = event.email;
      phone = event.phone;
      password = event.password;

      final isValid = validateLoginUseCase(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );

      emit(state.copyWith(isButtonEnabled: isValid));
    });

    on<LoginSubmitted>((event, emit) {
      emit(state.copyWith(isSuccess: true));
    });
  }
}
