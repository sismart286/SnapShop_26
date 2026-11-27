import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Config/Images.dart';
import 'package:snapshop/Controllers/ProductController.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/ProductPage/ProductPage.dart';
import 'package:snapshop/Widgets/PriceWidget.dart';

Widget ProductBox(List<ProductModel> productsList, int productIndex) {
  ProductController productController = Get.put(ProductController());

  return InkWell(
    onTap: () async {
      final relatedProducts = await productController.fetchRelatedProducts(
        productsList[productIndex].id,
        productsList[productIndex].subCategory,
      );
      Get.to(
        () => ProductPage(
          product: productsList[productIndex],
          relatedProducts: relatedProducts,
        ),
      );
    },
    child: SizedBox(
      width: 160,
      child: Column(
        children: [
          SizedBox(
            height: 160,
            width: 160,
            child: Card(
              color: bgGrey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(21),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.network(
                productsList[productIndex].images[0],
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              productsList[productIndex].name,
              maxLines: 2,
              // textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                PriceWidget(price: productsList[productIndex].price.toString()),
                SizedBox(width: 8),
                Text(
                  "${productsList[productIndex].discountPercentage.toString()}%",
                  style: TextStyle(
                    color: primaryGreen,
                    fontFamily: "Outfit",
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
