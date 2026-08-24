import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {

  final String name;
  final String image;
  final int price;
  final VoidCallback onTap;

  const ProductCard({
    required this.name,
    required this.image,
    required this.price,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),

        child: Padding(
            padding: EdgeInsets.all(10),

          child: Column(
            children: [
              Expanded(
                child: Image.asset(
                    image,
                    fit: BoxFit.cover,

                ),
              ),

              SizedBox(height: 10),

              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "₹$price",
                style: TextStyle(
                  color: Colors.green,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}