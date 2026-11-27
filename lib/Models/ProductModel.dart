import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountPercentage;
  final List<String> images;
  final String category;
  final String subCategory;
  final String subSubCategory;
  final String brand;
  final String snapStoreName;
  final int stockCount;
  final double rating;
  final int ratingCount;
  final List<String> reviews;
  final List<String> sizes;
  final List<String> colors;
  final List<String> tags;
  final bool isActive;
  final bool isFeatured;
  final int totalSold;
  final DateTime createdOn;
  final DateTime updatedOn;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.images,
    required this.category,
    required this.subCategory,
    required this.subSubCategory,
    required this.brand,
    required this.snapStoreName,
    required this.stockCount,
    required this.rating,
    required this.ratingCount,
    required this.reviews,
    required this.sizes,
    required this.colors,
    required this.tags,
    required this.isActive,
    required this.isFeatured,
    required this.totalSold,
    required this.createdOn,
    required this.updatedOn,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      price: (json["price"] ?? 0).toDouble(),
      discountPercentage: json["discountPercentage"] == null
          ? null
          : (json["discountPercentage"] as num).toDouble(),
      images: List<String>.from(json["images"] ?? []),
      category: json["category"] ?? "",
      subCategory: json["subCategory"] ?? "",
      subSubCategory: json["subSubCategory"] ?? "",
      brand: json["brand"] ?? "",
      snapStoreName: json["snapStoreName"] ?? "",
      stockCount: (json["stockCount"] ?? 0).toInt(),
      rating: (json["rating"] ?? 0).toDouble(),
      ratingCount: (json["ratingCount"] ?? 0).toInt(),
      reviews: List<String>.from(json["reviews"] ?? []),
      sizes: List<String>.from(json["sizes"] ?? []),
      colors: List<String>.from(json["colors"] ?? []),
      tags: List<String>.from(json["tags"] ?? []),
      isActive: json["isActive"] ?? true,
      isFeatured: json["isFeatured"] ?? false,
      totalSold: (json["totalSold"] ?? 0).toInt(),
      createdOn: json["createdOn"] is Timestamp
          ? (json["createdOn"] as Timestamp).toDate()
          : DateTime.now(),
      updatedOn: json["updatedOn"] is Timestamp
          ? (json["updatedOn"] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "price": price,
      "discountPercentage": discountPercentage,
      "images": images,
      "category": category,
      "subCategory": subCategory,
      "subSubCategory": subSubCategory,
      "brand": brand,
      "snapStoreName": snapStoreName,
      "stockCount": stockCount,
      "rating": rating,
      "ratingCount": ratingCount,
      "reviews": reviews,
      "sizes": sizes,
      "colors": colors,
      "tags": tags,
      "isActive": isActive,
      "isFeatured": isFeatured,
      "totalSold": totalSold,
      "createdOn": Timestamp.fromDate(createdOn),
      "updatedOn": Timestamp.fromDate(updatedOn),
    };
  }
}
