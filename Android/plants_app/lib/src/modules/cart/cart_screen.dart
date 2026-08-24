import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../checkout/checkout_screen.dart';
import '../../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: Text("My Cart"),
      ),

      body: Column(

        children: [

          Expanded(

            child: ListView.builder(

              itemCount: cartProvider.cartItems.length,

              itemBuilder: (context, index) {

                final item = cartProvider.cartItems[index];

                return Card(

                  margin: EdgeInsets.all(10),

                  child: ListTile(

                    leading: Image.asset(
                      item.image,
                      width: 50,
                    ),

                    title: Text(item.name),

                    subtitle: Text(
                      "₹${item.price} x ${item.quantity}",
                    ),

                    trailing: Row(

                      mainAxisSize: MainAxisSize.min,

                      children: [

                        IconButton(

                          onPressed: () {

                            cartProvider.decreaseQty(item);

                          },

                          icon: Icon(Icons.remove),
                        ),

                        Text(item.quantity.toString()),

                        IconButton(

                          onPressed: () {

                            cartProvider.increaseQty(item);

                          },

                          icon: Icon(Icons.add),
                        ),

                        IconButton(

                          onPressed: () {

                            cartProvider.removeItem(item);

                          },

                          icon: Icon(Icons.delete),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(

            padding: EdgeInsets.all(20),

            child: Column(

              children: [

                Text(
                  "Total: ₹${cartProvider.totalPrice}",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(),
                        ),
                      );
                    },

                    child: Text("Checkout"),
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}