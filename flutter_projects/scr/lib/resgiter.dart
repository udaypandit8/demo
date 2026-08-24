import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'main.dart';

void main() {
  runApp(const MyApp());
}
class Resgiter extends StatelessWidget {
  const Resgiter({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(),
     body: Container(
         margin: EdgeInsets.all(16),
         decoration: BoxDecoration(color: Colors.white
         ),
         child: Column(

             children:[
               Padding(padding: EdgeInsets.all(16)),
               TextField(
                 keyboardType: TextInputType.name,
                 decoration: InputDecoration(
                   labelText: 'name ',
                   border: OutlineInputBorder(),
                 ),
               ),
               SizedBox(height: 3,),
               TextField(
                 keyboardType: TextInputType.visiblePassword,
                 decoration: InputDecoration(
                   labelText: 'password ',
                   hintText: 'Nikhil108@',
                   prefixIcon: Icon(Icons.password),
                   border: OutlineInputBorder(),
                 ),
               ),
             ]
         )
     ),
   );
  }
}