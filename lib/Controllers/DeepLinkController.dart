import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/ProductPage/ProductPage.dart';

class DeepLinkController extends GetxController {
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  String? pendingProductId;
  bool _isAppReady = false;

  @override
  void onInit() {
    super.onInit();
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
    try {
      // 1. Handle link if app was terminated (cold start)
      final Uri? initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        final id = _extractProductId(initialUri);
        if (id != null) {
          if (_isAppReady) {
            await _openSharedProduct(id);
          } else {
            pendingProductId = id;
          }
        }
      }

      // 2. Handle link if app is already running in background
      _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
        final id = _extractProductId(uri);
        if (id != null) {
          if (_isAppReady) {
            _openSharedProduct(id);
          } else if (id != pendingProductId) {
            pendingProductId = id;
          }
        }
      });
    } catch (e) {
      Get.log("DeepLink._initDeepLinks error: $e");
    }
  }

  String? _extractProductId(Uri uri) {
    // Matches https://snapshop-32e87.web.app/product/<productId>
    if (uri.pathSegments.length >= 2 && uri.pathSegments[0] == 'product') {
      final String productId = uri.pathSegments[1].trim();
      return productId.isEmpty ? null : productId;
    }
    return null;
  }

  Future<void> checkPendingDeepLink() async {
    _isAppReady = true;
    if (pendingProductId != null) {
      final String id = pendingProductId!;
      pendingProductId = null;
      await _openSharedProduct(id);
    }
  }

  Future<void> _openSharedProduct(String productId) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection("products")
          .doc(productId)
          .get();

      if (!doc.exists || doc.data() == null) {
        Get.snackbar("Not Found", "This product is no longer available.");
        return;
      }

      final product = ProductModel.fromJson(doc.data()!);

      // Fetch related products so ProductPage has everything it needs
      final relatedSnapshots = await FirebaseFirestore.instance
          .collection("products")
          .where("isActive", isEqualTo: true)
          .where("subCategory", isEqualTo: product.subCategory)
          .limit(11)
          .get();

      final relatedProducts = relatedSnapshots.docs
          .map((d) => ProductModel.fromJson(d.data()))
          .where((p) => p.id != product.id)
          .take(10)
          .toList();

      Get.to(
        () => ProductPage(product: product, relatedProducts: relatedProducts),
        preventDuplicates: false,
      );
    } catch (e) {
      Get.log("DeepLink._openSharedProduct error: $e");
    }
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    super.onClose();
  }
}
