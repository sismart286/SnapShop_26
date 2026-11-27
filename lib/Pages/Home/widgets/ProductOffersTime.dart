import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Config/Images.dart';
import 'package:snapshop/Controllers/ProductController.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/ProductPage/ProductPage.dart';
import 'package:snapshop/Widgets/PriceWidget.dart';

Widget ProductOffersTime(RxList<ProductModel> productList) {
  ProductController productController = Get.put(ProductController());

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Groceries",
              style: TextStyle(
                fontFamily: "Outfit",
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "See All",
              style: TextStyle(
                color: primaryDeepGreen,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Obx(
          () => GridView.builder(
            // reverse: true,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 5),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              mainAxisExtent: 240,
            ),
            // itemCount: productList.length > 4 ? 4 : productList.length,
            itemCount: productList.length,
            itemBuilder: (context, index) {
              final product = productList[index];
              final discountInPercent = product.discountPercentage ?? 0;

              return InkWell(
                onTap: () async {
                  final relatedProducts = await productController
                      .fetchRelatedProducts(
                        productList[index].id,
                        productList[index].subCategory,
                      );
                  Get.to(
                    () => ProductPage(
                      product: product,
                      relatedProducts: relatedProducts,
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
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
                              child: product.images.isNotEmpty
                                  ? Image.network(
                                      product.images[0],
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Image.asset(
                                                AssetsImage.snapBoxLogo,
                                                fit: BoxFit.cover,
                                              ),
                                    )
                                  : Image.asset(
                                      AssetsImage.snapBoxLogo,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              product.name,
                              maxLines: 2,
                              textAlign: TextAlign.center,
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
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 10),
      ],
    ),
  );
}
