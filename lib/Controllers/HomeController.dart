import 'package:get/get.dart';
import 'package:snapshop/Controllers/ProductController.dart';
import 'package:snapshop/Models/ProductModel.dart';

class HomeController extends GetxController {
  RxList<ProductModel> productsByCategoryList = <ProductModel>[].obs;

  ProductController productController = Get.put(ProductController());

  @override
  void onInit() async {
    super.onInit();
    productsByCategoryList.value = await productController
        .fetchProductByCategory("grocery");
  }
}
