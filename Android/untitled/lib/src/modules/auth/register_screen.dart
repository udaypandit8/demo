import 'package:flutter/material.dart';
import '../../widgets/custom_buttom.dart';
import '../../widgets/custom_textfield.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void register() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      debugPrint("Fields required");
      return;
    }

    debugPrint("User Registered");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextfield(
              hint: "Email",
              controller: emailController,
            ),
            const SizedBox(height: 20),
            CustomTextfield(
              hint: "Password",
              controller: passwordController,
              isPassword: true,
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Register",
              onTap: register,
            ),
          ],
        ),
      ),
    );
  }
}