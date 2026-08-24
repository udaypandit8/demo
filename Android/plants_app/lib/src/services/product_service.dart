import 'package:cloud_firestore/cloud_firestore.dart';

class ProductService {

  Future<QuerySnapshot> getProducts() {

    return FirebaseFirestore.instance
        .collection("products")
        .get();

  }
}