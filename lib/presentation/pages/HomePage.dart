import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  const HomePage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome, $name",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text("Email : $email"),
            const SizedBox(height: 10),
            Text("Phone : $phone"),
          ],
        ),
      ),
    );
  }
}
