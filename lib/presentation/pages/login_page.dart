import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';
import 'HomePage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController passCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController();
    emailCtrl = TextEditingController();
    phoneCtrl = TextEditingController();
    passCtrl = TextEditingController();
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bloc Login Form")),
      body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.isSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => HomePage(
                    name: nameCtrl.text,
                    email: emailCtrl.text,
                    phone: phoneCtrl.text,
                  ),
                ),
              );
            }
          },

          child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                buildField(context, "Name", nameCtrl),
                buildField(context, "Email", emailCtrl),
                buildField(context, "Phone", phoneCtrl),
                buildField(context, "Password", passCtrl, isPassword: true),
                const SizedBox(height: 25),

                BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: state.isButtonEnabled
                          ? () {
                        if (_formKey.currentState!.validate()) {
                          context
                              .read<LoginBloc>()
                              .add(LoginSubmitted());
                        }
                      }
                          : null,
                      child: const Text("Login"),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField(
      BuildContext context,
      String label,
      TextEditingController controller, {
        bool isPassword = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }

          if (label == "Name" && value.length < 6) {
            return "Name must be at least 6 letters";
          }

          if (label == "Password" && value.length < 7) {
            return "Password must be at least 7 characters";
          }

          return null;
        },

        onChanged: (_) {
          context.read<LoginBloc>().add(
            LoginTextChanged(
              name: nameCtrl.text,
              email: emailCtrl.text,
              phone: phoneCtrl.text,
              password: passCtrl.text,
            ),
          );
        },
      ),
    );
  }
}
