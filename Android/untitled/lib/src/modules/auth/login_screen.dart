import 'package:flutter/material.dart';
import '../../widgets/custom_buttom.dart';
import '../../widgets/custom_textfield.dart';

class LoginScreen extends StatelessWidget  {
  LoginScreen({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login(BuildContext context){
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if(email.isEmpty||password.isEmpty){
      debugPrint("Field required");
      return;
    }
    if (!email.contains("@")) {
      debugPrint("Invalid Email");
    } else if (password.length < 6) {
      debugPrint("Password too short");
    } else{
    debugPrint("Login Success");
    Navigator.pushReplacementNamed(context, '/main');
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(padding: const EdgeInsets.all(16),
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
              text: "Login",
              onTap: () => login(context),
          ),
        ],
      ),
      ),
    );
  }

}