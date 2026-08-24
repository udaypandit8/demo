import 'package:flutter/material.dart';
import 'order_success_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../services/order_service.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  String selectedMethod = "COD";

  @override
  Widget build(BuildContext context) {
    final cartProvider =
    Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            RadioListTile(
              title: const Text("Cash On Delivery"),
              value: "COD",
              groupValue: selectedMethod,

              onChanged: (value) {
                setState(() {
                  selectedMethod = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("UPI"),
              value: "UPI",
              groupValue: selectedMethod,

              onChanged: (value) {
                setState(() {
                  selectedMethod = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("Credit Card"),
              value: "Credit Card",
              groupValue: selectedMethod,

              onChanged: (value) {
                setState(() {
                  selectedMethod = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("Debit Card"),
              value: "Debit Card",
              groupValue: selectedMethod,

              onChanged: (value) {
                setState(() {
                  selectedMethod = value!;
                });
              },
            ),
            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),

                child: Column(
                  children: [

                    const Text(
                      "Order Summary",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Text(
                      "Items: ${cartProvider.cartItems.length}",
                    ),

                    Text(
                      "Total: ₹${cartProvider.totalPrice}",
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(


              onPressed: () async {

                final cartProvider =
                Provider.of<CartProvider>(
                  context,
                  listen: false,
                );

                final user =
                    FirebaseAuth.instance.currentUser;
                if (cartProvider.cartItems.isEmpty) {

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Cart is empty",
                      ),
                    ),
                  );

                  return;
                }

                if (user == null) return;

                try {

                  await OrderService().saveOrder(
                    userId: user.uid,
                    total: cartProvider.totalPrice,
                    paymentMethod: selectedMethod,
                  );

                  cartProvider.clearCart();

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderSuccessScreen(),
                    ),
                  );

                } catch (e) {

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(e.toString()),
                    ),
                  );
                }
              },

              child: const Text("Place Order",),
            )

          ],
        ),
      ),
    );
  }
}