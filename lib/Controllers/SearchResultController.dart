import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/SearchResultsPage/SearchResultsPage.dart';

class SearchResultController extends GetxController {
  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  final RxList<String> recentSearches = <String>[].obs;
  // CHANGED: Fixed spelling to searchResultProducts
  final RxList<ProductModel> searchResultProducts = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString currentQuery = "".obs;

  List<ProductModel> _allActiveProducts = [];

  Future<void> onSearchSubmitted(String rawQuery) async {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) return;

    recentSearches.removeWhere(
      (item) => item.toLowerCase() == trimmed.toLowerCase(),
    );
    recentSearches.insert(0, trimmed);

    if (recentSearches.length > 5) {
      recentSearches.removeLast();
    }

    currentQuery.value = trimmed;

    if (Get.currentRoute != '/SearchResultsPage') {
      Get.to(() => SearchResultsPage(searchedProducts: searchResultProducts));
    }

    await searchProducts(trimmed);
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final trimmedQuery = query.trim().toLowerCase();
    if (trimmedQuery.isEmpty) {
      // CHANGED: Updated reference to searchResultProducts
      searchResultProducts.clear();
      return [];
    }

    try {
      isLoading.value = true;

      if (_allActiveProducts.isEmpty) {
        final snapshot = await firestore
            .collection("products")
            .where("isActive", isEqualTo: true)
            .get();

        _allActiveProducts = snapshot.docs
            .map((doc) => ProductModel.fromJson(doc.data()))
            .toList();
      }

      final queryWords = trimmedQuery
          .split(RegExp(r'\s+'))
          .where((word) => word.isNotEmpty)
          .toList();

      final matchedProducts = _allActiveProducts.where((product) {
        final name = product.name.toLowerCase();
        final category = product.category.toLowerCase();
        final subCategory = product.subCategory.toLowerCase();
        final subSubCategory = product.subSubCategory.toLowerCase();
        final brand = product.brand.toLowerCase();
        final tags = product.tags.map((t) => t.toLowerCase()).toList();

        return queryWords.every((word) {
          return name.contains(word) ||
              category.contains(word) ||
              subCategory.contains(word) ||
              subSubCategory.contains(word) ||
              brand.contains(word) ||
              tags.any((tag) => tag.contains(word));
        });
      }).toList();

      // CHANGED: Updated reference to searchResultProducts
      searchResultProducts.value = matchedProducts;
      return matchedProducts;
    } catch (e) {
      Get.log("searchProducts.error: $e");
      // CHANGED: Updated reference to searchResultProducts
      searchResultProducts.clear();
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  void clearProductCache() {
    _allActiveProducts.clear();
  }
}
