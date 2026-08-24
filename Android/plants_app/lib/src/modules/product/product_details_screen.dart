import 'package:flutter/material.dart';
import 'package:plants_app/src/models/product_model.dart';
import 'package:provider/provider.dart';

import '../../providers/cart_provider.dart';
class ProductDetailsScreen extends StatelessWidget {

  final ProductModel product;

  const ProductDetailsScreen({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Center(
                  child: Image.asset(product.image),
                ),
            ),
            SizedBox(height: 20),

            Text(
              product.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "₹${product.price}",
              style: TextStyle(
                fontSize: 24,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 20),

            Text("Beautiful indoor plant for your home decoration.",
            ),

            SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  Provider.of<CartProvider>(
                    context,
                    listen: false,
                  ).addToCart(product);

                  ScaffoldMessenger.of(context).showSnackBar(

                    SnackBar(
                      content: Text("Added to cart"),
                    ),
                  );
                },

                child: Text("Add To Cart"),
              )
            ),

          ],
        ),
      ),
    );
  }
}