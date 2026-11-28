import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/SearchResultsPage/SearchResultsPage.dart';

class SearchResultController extends GetxController {
  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  final RxList<String> recentSearches = <String>[].obs;
  final RxList<ProductModel> searchResultProducts = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString currentQuery = "".obs;

  List<ProductModel> _allActiveProducts = [];

  @override
  void onInit() {
    super.onInit();
    _loadAllProducts();
  }

  Future<void> _loadAllProducts() async {
    try {
      final snapshot = await firestore.collection("products").get();

      _allActiveProducts = snapshot.docs
          .where((doc) {
            final data = doc.data();
            final active = data["isActive"];
            // Handles missing field, bool true, or String "true"
            return active == null ||
                active == true ||
                active.toString() == "true";
          })
          .map((doc) => ProductModel.fromJson(doc.data()))
          .toList();

      Get.log(
        "SearchResultController loaded ${_allActiveProducts.length} products",
      );
    } catch (e) {
      Get.log("_loadAllProducts.error: $e");
    }
  }

  /// Returns matching product names/brands/categories for SearchAnchor suggestions
  List<String> getSuggestions(String rawQuery) {
    final query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) return [];

    final Set<String> matches = {};
    for (final product in _allActiveProducts) {
      if (product.name.toLowerCase().contains(query)) {
        matches.add(product.name);
      } else if (product.brand.toLowerCase().contains(query)) {
        matches.add(product.brand);
      } else if (product.subCategory.toLowerCase().contains(query)) {
        matches.add(product.subCategory);
      }
      if (matches.length >= 8) break;
    }
    return matches.toList();
  }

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
      Get.to(
        () => SearchResultsPage(searchedProducts: searchResultProducts),
        routeName: '/SearchResultsPage',
      );
    }

    await searchProducts(trimmed);
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final trimmedQuery = query.trim().toLowerCase();
    if (trimmedQuery.isEmpty) {
      searchResultProducts.clear();
      return [];
    }

    try {
      isLoading.value = true;

      if (_allActiveProducts.isEmpty) {
        await _loadAllProducts();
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

      searchResultProducts.value = matchedProducts;
      return matchedProducts;
    } catch (e) {
      Get.log("searchProducts.error: $e");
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
