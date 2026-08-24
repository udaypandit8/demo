class OrderModel {

  final String name;
  final String phone;
  final String address;
  final double totalAmount;
  final String paymentMethod;

  OrderModel({
    required this.name,
    required this.phone,
    required this.address,
    required this.totalAmount,
    required this.paymentMethod,
  });
}