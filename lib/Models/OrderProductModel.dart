import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapshop/Models/AddressModel.dart';

class OrderProductModel {
  final String id;
  final String productId;
  final String orderNumber;
  final String trackingId;
  final String size;
  final String color;
  final int quantity;
  final double price;
  final double totalPrice;
  final AddressModel address;
  final String paymentMethod;
  final double givenRating;
  final String givenReview;
  final bool isReturnEnabled;
  final String returnReson;
  final bool isReplaceEnabled;
  final String replaceReson;
  final List<String> replaceItemImages;
  final DateTime orderedDate;
  final DateTime expectedDeliveryDate;
  final DateTime? deliveredDate;
  final String invoiceUrl;
  final String warrantyUrl;
  final String packingSlipUrl;

  OrderProductModel({
    required this.id,
    required this.productId,
    required this.orderNumber,
    required this.trackingId,
    required this.size,
    required this.color,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    required this.address,
    required this.paymentMethod,
    this.givenRating = 0,
    this.givenReview = "",
    this.isReturnEnabled = false,
    this.returnReson = "",
    this.isReplaceEnabled = false,
    this.replaceReson = "",
    this.replaceItemImages = const [],
    required this.orderedDate,
    required this.expectedDeliveryDate,
    this.deliveredDate,
    this.invoiceUrl = "",
    this.warrantyUrl = "",
    this.packingSlipUrl = "",
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) {
    return OrderProductModel(
      id: json["id"] ?? "",
      productId: json["productId"] ?? "",
      orderNumber: json["orderNumber"] ?? "",
      trackingId: json["trackingId"] ?? "",
      size: json["size"] ?? "",
      color: json["color"] ?? "",
      quantity: (json["quantity"] ?? 1).toInt(),
      price: (json["price"] ?? 0).toDouble(),
      totalPrice: (json["totalPrice"] ?? 0).toDouble(),
      address: AddressModel.fromJson(
        Map<String, dynamic>.from(json["address"] ?? {}),
      ),
      paymentMethod: json["paymentMethod"] ?? "",
      givenRating: (json["givenRating"] ?? 0).toDouble(),
      givenReview: json["givenReview"] ?? "",
      isReturnEnabled: json["isReturnEnabled"] ?? false,
      returnReson: json["returnReson"] ?? "",
      isReplaceEnabled: json["isReplaceEnabled"] ?? false,
      replaceReson: json["replaceReson"] ?? "",
      replaceItemImages: List<String>.from(json["replaceItemImages"] ?? []),
      orderedDate: (json["orderedDate"] as Timestamp).toDate(),
      expectedDeliveryDate: (json["expectedDeliveryDate"] as Timestamp)
          .toDate(),
      deliveredDate: json["deliveredDate"] == null
          ? null
          : (json["deliveredDate"] as Timestamp).toDate(),
      invoiceUrl: json["invoiceUrl"] ?? "",
      warrantyUrl: json["warrantyUrl"] ?? "",
      packingSlipUrl: json["packingSlipUrl"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "productId": productId,
      "orderNumber": orderNumber,
      "trackingId": trackingId,
      "size": size,
      "color": color,
      "quantity": quantity,
      "price": price,
      "totalPrice": totalPrice,
      "address": address.toJson(),
      "paymentMethod": paymentMethod,
      "givenRating": givenRating,
      "givenReview": givenReview,
      "isReturnEnabled": isReturnEnabled,
      "returnReson": returnReson,
      "isReplaceEnabled": isReplaceEnabled,
      "replaceReson": replaceReson,
      "replaceItemImages": replaceItemImages,
      "orderedDate": Timestamp.fromDate(orderedDate),
      "expectedDeliveryDate": Timestamp.fromDate(expectedDeliveryDate),
      "deliveredDate": deliveredDate == null
          ? null
          : Timestamp.fromDate(deliveredDate!),
      "invoiceUrl": invoiceUrl,
      "warrantyUrl": warrantyUrl,
      "packingSlipUrl": packingSlipUrl,
    };
  }
}

//   // Total for this order line
//   double get totalPrice => price * quantity;
