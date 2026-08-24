import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:plants_app/src/models/product_model.dart';
import 'package:plants_app/src/modules/product/product_details_screen.dart';
import 'package:plants_app/src/widgets/product_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class ProductListingScreen extends StatelessWidget {


  ProductListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Plants"),
      ),
      body:  FutureBuilder<QuerySnapshot>(
        future: FirebaseFirestore.instance
            .collection("products")
            .get(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (snapshot.hasError) {

            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          if (!snapshot.hasData) {

            return const Center(
              child: Text("No Products Found"),
            );
          }

          final products = snapshot.data!.docs
              .map(
                (doc) => ProductModel.fromMap(
              doc.data()
              as Map<String, dynamic>,
            ),
          )
              .toList();

          return GridView.builder(

            padding: const EdgeInsets.all(12),

            itemCount: products.length,

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),

            itemBuilder: (context, index) {

              final product = products[index];

              return ProductCard(
                name: product.name,
                image: product.image,
                price: product.price,

                onTap: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProductDetailsScreen(
                            product: product,
                          ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
