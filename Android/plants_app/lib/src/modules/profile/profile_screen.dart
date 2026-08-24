import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  Future<void> logout(BuildContext context) async{
    await FirebaseAuth.instance.signOut();
    Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,

    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.person,
              size:100,
              color: Colors.green,
            ),
            const SizedBox(height: 20),
            Text(FirebaseAuth.instance.currentUser?.email ?? "No Email",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
                onPressed: (){
              logout(context);
            },
                child: const Text(
                  "Logout",
                ),
            ),
          ],
        ),
    ),
    );
  }

}