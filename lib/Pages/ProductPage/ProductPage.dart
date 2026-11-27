import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Config/Images.dart';
import 'package:snapshop/Controllers/ProductController.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:snapshop/Pages/CartPage/CartPage.dart';
import 'package:snapshop/Pages/OrderPage/OrderPage.dart';
import 'package:snapshop/Pages/ProductPage/Widgets/ProductImagesWidget.dart';
import 'package:snapshop/Widgets/BottonProductsWidget.dart';
import 'package:snapshop/Widgets/GreenBackButton.dart';
import 'package:snapshop/Widgets/PriceWidget.dart';

class ProductPage extends StatelessWidget {
  final ProductModel product;
  final List<ProductModel> relatedProducts;
  const ProductPage({
    super.key,
    required this.product,
    required this.relatedProducts,
  });

  @override
  Widget build(BuildContext context) {
    double viewportFraction = 0.9;
    double slideGap = 10;
    double screenWidth = MediaQuery.of(context).size.width;
    double imageWidth = screenWidth * viewportFraction - slideGap;

    List<String> bannerImages = product.images;
    List<Color> productColors = [
      Colors.black,
      Colors.red,
      Colors.green,
      Colors.yellow,
      Colors.blue,
    ];

    ProductController productController = Get.put(ProductController());

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  ProductImagesWidget(bannerImages, context),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: "Outfit",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: TextStyle(
                                color: greyBlack,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),

                            // RATINGS AS STARS
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: midBlack,
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(5, (index) {
                                  final double rating = product.rating
                                      .toDouble();
                                  IconData starIcon;

                                  if (index + 1 <= rating) {
                                    starIcon = Icons.star;
                                  } else if (index + 0.5 <= rating) {
                                    starIcon = Icons.star_half;
                                  } else {
                                    starIcon = Icons.star_border;
                                  }

                                  return Icon(
                                    starIcon,
                                    color: Colors.amber,
                                    size: 18,
                                  );
                                }),
                              ),
                            ),

                            Text(
                              "(${product.ratingCount})",
                              style: TextStyle(
                                color: midBlack,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            product.ratingCount == 0
                                ? Text(
                                    "This product newly added on SnapShop",
                                    style: TextStyle(
                                      color: black,
                                      fontFamily: "Outfit",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  )
                                : Text(
                                    "${product.ratingCount}+ bought in last month",
                                    style: TextStyle(
                                      color: black,
                                      fontFamily: "Outfit",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),

                            Obx(
                              () => Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (productController.wishlistProducts
                                          .contains(product.id)) {
                                        productController.removeFromWishlist(
                                          product.id,
                                        );
                                      } else {
                                        productController.addToWishlist(
                                          product.id,
                                        );
                                      }
                                    },
                                    child: Icon(
                                      Icons.favorite,
                                      size: 27,
                                      color:
                                          productController.wishlistProducts
                                              .contains(product.id)
                                          ? Colors.red
                                          : lightGrey,
                                    ),
                                  ),
                                  SizedBox(width: 8),

                                  InkWell(
                                    onTap: () {
                                      final String productLink =
                                          "https://snapshop-32e87.web.app/product/${product.id}";
                                      final String shareText =
                                          "Check out ${product.name} on SnapShop for ₹${product.price}!\n$productLink";

                                      SharePlus.instance.share(
                                        ShareParams(
                                          text: shareText,
                                          subject: product.name,
                                        ),
                                      );
                                    },
                                    child: const Icon(Icons.share_outlined),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),

                        // BRAND NAME
                        Row(
                          children: [
                            Text(
                              "Brand: ",
                              style: TextStyle(
                                color: black,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              product.brand,
                              style: TextStyle(
                                color: primaryDeepGreen,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        // STORE NAME
                        Row(
                          children: [
                            Text(
                              "Store: ",
                              style: TextStyle(
                                color: black,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              product.snapStoreName,
                              style: TextStyle(
                                color: primaryDeepGreen,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 8),

                        //PRICE AND DISCOUNT %
                        Row(
                          children: [
                            PriceWidget(
                              price: product.price.toString(),
                              size: 20,
                              fontweight: FontWeight.w500,
                            ),
                            SizedBox(width: 5),
                            Text(
                              "${product.discountPercentage.toString()} % off",
                              style: TextStyle(
                                color: primaryGreen,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 5),

                        //SIZE
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Size",
                              style: TextStyle(
                                color: black,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: primaryExtraLightGreen,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: product.sizes
                                    .map(
                                      (size) => Container(
                                        constraints: BoxConstraints(
                                          minHeight: 40,
                                          minWidth: 40,
                                        ),
                                        padding: EdgeInsets.all(5),
                                        margin: EdgeInsets.only(right: 15),
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          border: BoxBorder.all(
                                            color: primaryDeepGreen,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            size,
                                            style: TextStyle(
                                              color: black,
                                              fontFamily: "Outfit",
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),

                        //COLORS
                        product.colors.isEmpty
                            ? SizedBox.shrink()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Colors",
                                    style: TextStyle(
                                      color: black,
                                      fontFamily: "Outfit",
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    spacing: 10,
                                    children: product.colors
                                        .map(
                                          (e) => Row(
                                            children: [
                                              InkWell(
                                                onTap: () {},
                                                child: Container(
                                                  height: 35,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                    color: lightGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          100,
                                                        ),
                                                  ),
                                                  padding: EdgeInsets.all(2),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Color(
                                                        int.parse(e),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            100,
                                                          ),
                                                    ),
                                                    padding: EdgeInsets.all(5),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ),
                        SizedBox(height: 10),

                        //About The Product
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "About",
                              style: TextStyle(
                                color: black,
                                fontFamily: "Outfit",
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Container(
                              padding: const EdgeInsets.only(
                                left: 20,
                                right: 20,
                                top: 10,
                                bottom: 5,
                              ),
                              decoration: BoxDecoration(
                                color: primaryExtraLightGreen,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.description,
                                    maxLines: 6,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: black,
                                      fontFamily: "Outfit",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: white,
                                            shape: const RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                    top: Radius.circular(20),
                                                  ),
                                            ),
                                            builder: (context) {
                                              return DraggableScrollableSheet(
                                                initialChildSize: 0.55,
                                                minChildSize: 0.35,
                                                maxChildSize: 0.85,
                                                expand: false,
                                                builder: (context, scrollController) {
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.fromLTRB(
                                                          20,
                                                          12,
                                                          20,
                                                          20,
                                                        ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // Drag handle
                                                        Center(
                                                          child: Container(
                                                            width: 40,
                                                            height: 4,
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 14,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color: greyBlack
                                                                  .withValues(
                                                                    alpha: 0.3,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    10,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text(
                                                              "About this product",
                                                              style: TextStyle(
                                                                color: black,
                                                                fontFamily:
                                                                    "Outfit",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 18,
                                                              ),
                                                            ),
                                                            IconButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                    context,
                                                                  ),
                                                              icon: Icon(
                                                                Icons.close,
                                                                color: black,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const Divider(),
                                                        const SizedBox(
                                                          height: 8,
                                                        ),
                                                        Expanded(
                                                          child: SingleChildScrollView(
                                                            controller:
                                                                scrollController,
                                                            child: Text(
                                                              product
                                                                  .description,
                                                              style: TextStyle(
                                                                color: black,
                                                                fontFamily:
                                                                    "Outfit",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                fontSize: 15,
                                                                height: 1.5,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          child: Text(
                                            "Know more",
                                            style: TextStyle(
                                              color: Colors.blue,
                                              fontFamily: "Outfit",
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Row(
                      children: [BottomProductsWidgets(relatedProducts)],
                    ),
                  ),
                  SizedBox(height: 80),
                ],
              ),
            ),

            // GREEN BACK BUTTON
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: GreenBackButton(),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CupertinoButton(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            onPressed: () {
              Get.to(() => OrderPage());
            },
            color: primaryDeepGreen,
            child: Text(
              "Buy Now",
              style: TextStyle(
                color: white,
                fontFamily: "Outfit",
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            onPressed: () {
              Get.to(() => CartPage());
            },
            color: midBlack,
            child: Text(
              "Add To Cart",
              style: TextStyle(
                color: white,
                fontFamily: "Outfit",
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
