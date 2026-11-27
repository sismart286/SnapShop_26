import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Controllers/ProductController.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/ProductPage/ProductPage.dart';
import 'package:snapshop/Widgets/PriceWidget.dart';

Widget BottomProductsWidgets(List<ProductModel> productsList) {
  ProductController productController = Get.find<ProductController>();
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: productsList.map((product) {
        return InkWell(
          onTap: () async {
            final relatedProducts = await productController
                .fetchRelatedProducts(product.id, product.subCategory);
            Get.to(
              () => ProductPage(
                product: product,
                relatedProducts: relatedProducts,
              ),
              preventDuplicates: false,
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
                    child: Image.network(product.images[0], fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    product.name,
                    maxLines: 2,
                    // textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PriceWidget(price: product.price.toString()),
                    SizedBox(width: 5),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: primaryLightGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Text(
                            "06:33:23",
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, -4),
                            child: Text(
                              "to end offer",
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    ),
  );
}
