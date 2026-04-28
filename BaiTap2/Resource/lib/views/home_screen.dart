import 'package:flutter/material.dart';
import '../controller/auth_controller.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final String email;
  final AuthController _authController = AuthController();

  HomeScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _authController.logoutUser();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Center(child: Text('Welcome, $email')),
    );
  }
}
