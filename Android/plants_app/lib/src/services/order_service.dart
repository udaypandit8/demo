import 'package:cloud_firestore/cloud_firestore.dart';

class OrderService {

  Future<void> saveOrder({
    required String userId,
    required int total,
    required String paymentMethod,
  }) async {

    await FirebaseFirestore.instance
        .collection("orders")
        .add({

      "userId": userId,
      "total": total,
      "paymentMethod": paymentMethod,
      "createdAt": Timestamp.now(),

    });
  }
}