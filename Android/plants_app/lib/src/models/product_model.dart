class ProductModel {
  final String name;
  final String image;
  final int    price;
  final String category;

  int quantity;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.category,
    this.quantity=1,
  });

  factory ProductModel.fromMap(
      Map<String, dynamic> data,
      ) {
    return ProductModel(
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      price: data['price'] ?? 0,
      category: data['category'] ?? '',
    );
  }
}