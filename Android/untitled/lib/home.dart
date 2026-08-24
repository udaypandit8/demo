
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HI"),
      ),
      body: Center(
        child: ElevatedButton(onPressed:(){}, 
            child: Text('Insert'),
        ),
      ),
    );
  }
}