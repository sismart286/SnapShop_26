import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:snapshop/Models/ProductModel.dart';

class ProductController extends GetxController {
  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;
  final firestorage = FirebaseStorage.instance;

  // RxBool isWishlistProduct = false.obs;
  final RxList<String> wishlistProducts = <String>[].obs;

  @override
  void onInit() async {
    super.onInit();
    await fetchWishlistProducts();
  }

  // FETCH PRODUCTS BY CATEGORY
  Future<List<ProductModel>> fetchProductByCategory(String category) async {
    try {
      final snapshot = await firestore
          .collection("products")
          // .where("category", isEqualTo: category.trim())
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      log("fetchProductByCategory.error: $e");
      return [];
    }
  }

  // 1. Fetch the user's saved wishlist IDs from Firestore
  Future<void> fetchWishlistProducts() async {
    final uid = auth.currentUser?.uid;
    if (uid == null) return;

    try {
      final userDoc = await firestore.collection("users").doc(uid).get();
      wishlistProducts.value = List<String>.from(
        userDoc.data()?["wishlist"] ?? [],
      );
    } catch (e) {
      log("fetchWishlistIds.error: $e");
    }
  }

  // ADD TO WISHLIST
  Future<void> addToWishlist(String productId) async {
    final uid = auth.currentUser?.uid;
    if (uid == null) return;

    await firestore.collection("users").doc(uid).update({
      "wishlist": FieldValue.arrayUnion([productId]),
    });

    if (!wishlistProducts.contains(productId)) {
      wishlistProducts.add(productId);
    }
  }

  // REMOVE FROM WISHLIST
  Future<void> removeFromWishlist(String productId) async {
    final uid = auth.currentUser?.uid;
    if (uid == null) return;

    await firestore.collection("users").doc(uid).update({
      "wishlist": FieldValue.arrayRemove([productId]),
    });

    wishlistProducts.remove(productId);
  }

  // FETCH RELATED PRODUCTS
  Future<List<ProductModel>> fetchRelatedProducts(
    String productId,
    String subCategory,
  ) async {
    final trimmedSubCategory = subCategory.trim();
    if (trimmedSubCategory.isEmpty) return [];

    try {
      final snapshots = await firestore
          .collection("products")
          .where("isActive", isEqualTo: true)
          .where("subCategory", isEqualTo: trimmedSubCategory)
          .limit(11)
          .get();

      return snapshots.docs
          .map((doc) => ProductModel.fromJson(doc.data()))
          .where((product) => product.id != productId.trim())
          .take(10)
          .toList();
    } catch (e) {
      log("fetchRelatedProducts.error: $e");
      return [];
    }
  }
}
