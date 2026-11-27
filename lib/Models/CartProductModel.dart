import 'package:cloud_firestore/cloud_firestore.dart';

class CartModel {
  final String id;
  final String productId;
  final double price;
  final int quantity;
  final String size;
  final String color;
  final DateTime addedOn;

  CartModel({
    required this.id,
    required this.productId,
    required this.price,
    required this.quantity,
    required this.size,
    required this.color,
    required this.addedOn,
  });

  // Total for this cart line
  double get totalPrice => price * quantity;

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json["id"] ?? "",
      productId: json["productId"] ?? "",
      price: (json["price"] ?? 0).toDouble(),
      quantity: (json["quantity"] ?? 1).toInt(),
      size: json["size"] ?? "",
      color: json["color"] ?? "",
      addedOn: (json["addedOn"] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "productId": productId,
      "price": price,
      "quantity": quantity,
      "size": size,
      "color": color,
      "addedOn": Timestamp.fromDate(addedOn),
    };
  }

  CartModel copyWith({int? quantity}) {
    return CartModel(
      id: id,
      productId: productId,
      price: price,
      quantity: quantity ?? this.quantity,
      size: size,
      color: color,
      addedOn: addedOn,
    );
  }
}
