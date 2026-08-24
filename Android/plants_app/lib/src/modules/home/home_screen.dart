import 'package:flutter/material.dart';
import 'package:plants_app/src/modules/product/product_listing_screen.dart';
import 'package:plants_app/src/modules/cart/cart_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Homepage"),

        actions: [

          IconButton(

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) => CartScreen(),
                ),
              );
            },

            icon: Icon(Icons.shopping_cart),
          ),

        ],
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductListingScreen(),
              ),
            );
          },
          child: Text("Open Products"),
        ),
      ),
    );
  }
}