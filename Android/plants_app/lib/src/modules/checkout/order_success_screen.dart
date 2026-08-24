import 'package:flutter/material.dart';
import 'package:plants_app/src/modules/home/main_screen.dart';
class OrderSuccessScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.check_circle,
              size: 120,
              color: Colors.green,
            ),

            SizedBox(height: 20),

            Text(
              "Order Placed Successfully",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(

              onPressed: () {

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MainScreen(),
                  ),
                      (route) => false,
                );
              },

              child: Text("Back To Home"),
            ),
          ],
        ),
      ),
    );
  }
}