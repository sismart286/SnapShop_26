import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Config/Images.dart';
import 'package:snapshop/Controllers/CustomerCareController.dart';
import 'package:snapshop/Pages/CustomerCarePage/Widgets/ChatBubble.dart';

class CustomerCarePage extends StatelessWidget {
  const CustomerCarePage({super.key});

  @override
  Widget build(BuildContext context) {
    CustomerCareController customerCareController = Get.put(
      CustomerCareController(),
    );

    return Scaffold(
      backgroundColor: primaryGreen,
      appBar: AppBar(
        backgroundColor: primaryGreen,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Image.asset(AssetsImage.backIcon, width: 23, color: white),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.support_agent, color: white, weight: 5, size: 30),
            SizedBox(width: 10),
            Text(
              "Customer Support",
              style: TextStyle(
                color: white,
                fontFamily: "Outfit",
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        margin: EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          color: bgGrey,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 10,
            bottom: 20,
            right: 10,
            left: 10,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                TextField(
                  controller: customerCareController.nameController,
                  decoration: InputDecoration(hintText: "Product name"),
                ),
                TextField(
                  controller: customerCareController.descriptionController,
                  decoration: InputDecoration(hintText: "Description"),
                ),
                TextField(
                  controller: customerCareController.priceController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(hintText: "Price"),
                ),
                TextField(
                  controller:
                      customerCareController.discountPercentageController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(hintText: "Discount In Percent"),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () async {
                        await customerCareController.pickImage(
                          ImageSource.gallery,
                        );
                      },
                      icon: Icon(Icons.image, size: 50),
                    ),

                    Obx(
                      () => customerCareController.selectedImagePath.value == ""
                          ? SizedBox.shrink()
                          : Flexible(
                              child: Row(
                                children: [
                                  Image.file(
                                    File(
                                      customerCareController
                                          .selectedImagePath
                                          .value,
                                    ),
                                    width: 200,
                                    height: 200,
                                  ),
                                  customerCareController.isLoading.value == true
                                      ? CircularProgressIndicator()
                                      : ElevatedButton(
                                          onPressed: () async {
                                            customerCareController
                                                        .selectedImagePath
                                                        .value !=
                                                    ""
                                                ? customerCareController
                                                      .imageFiles
                                                      .add(
                                                        customerCareController
                                                            .selectedImagePath
                                                            .value,
                                                      )
                                                : log(
                                                    "selectedImagePath.value is empty.",
                                                  );

                                            customerCareController
                                                    .selectedImagePath
                                                    .value =
                                                "";
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: primaryGreen,
                                          ),
                                          child: Text(
                                            "Add",
                                            style: TextStyle(color: black),
                                          ),
                                        ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
                Obx(
                  () => customerCareController.productImages == []
                      ? Row(children: [])
                      : SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            spacing: 10,
                            children: customerCareController.imageFiles
                                .map(
                                  (imagePath) =>
                                      Image.file(File(imagePath), width: 150),
                                )
                                .toList(),
                          ),
                        ),
                ),

                TextField(
                  controller: customerCareController.categoryController,
                  decoration: InputDecoration(hintText: "Category"),
                ),
                TextField(
                  controller: customerCareController.subCategoryController,
                  decoration: InputDecoration(hintText: "SubCategory"),
                ),
                TextField(
                  controller: customerCareController.subSubCategoryController,
                  decoration: InputDecoration(hintText: "SubSubCategory"),
                ),
                TextField(
                  controller: customerCareController.brandController,
                  decoration: InputDecoration(hintText: "Brand"),
                ),
                TextField(
                  controller: customerCareController.snapStoreNameController,
                  decoration: InputDecoration(hintText: "Snap Store Name"),
                ),
                TextField(
                  controller: customerCareController.stockCountController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(hintText: "Stock Count"),
                ),
                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        controller: customerCareController.sizesController,
                        decoration: InputDecoration(hintText: "Sizes"),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (customerCareController.sizesController.text
                            .trim()
                            .isNotEmpty) {
                          customerCareController.sizes.add(
                            customerCareController.sizesController.text
                                .trim()
                                .toUpperCase(),
                          );
                        }
                        customerCareController.sizesController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: customerCareController.sizes.isEmpty
                            ? lightGrey
                            : primaryGreen,
                      ),
                      child: Text("Upload", style: TextStyle(color: black)),
                    ),
                  ],
                ),
                Obx(
                  () => customerCareController.sizes.isEmpty
                      ? Row(children: [])
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    spacing: 10,
                                    children: customerCareController.sizes
                                        .map(
                                          (size) => Text(
                                            size,
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                customerCareController.sizes.clear();
                              },
                              icon: Icon(
                                Icons.clear,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                ),

                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        controller: customerCareController.colorsController,
                        decoration: InputDecoration(hintText: "Colors"),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (customerCareController.colorsController.text
                            .trim()
                            .isNotEmpty) {
                          customerCareController.colors.add(
                            customerCareController.colorsController.text.trim(),
                          );
                        }
                        customerCareController.colorsController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: customerCareController.sizes.isEmpty
                            ? lightGrey
                            : primaryGreen,
                      ),
                      child: Text("Upload", style: TextStyle(color: black)),
                    ),
                  ],
                ),

                Obx(
                  () => customerCareController.colors.isEmpty
                      ? Row(children: [])
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    spacing: 10,
                                    children: customerCareController.colors
                                        .map(
                                          (color) => Text(
                                            color,
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                customerCareController.colors.clear();
                              },
                              icon: Icon(
                                Icons.clear,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                ),

                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        controller: customerCareController.tagsController,
                        decoration: InputDecoration(hintText: "Tags"),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (customerCareController.tagsController.text
                            .trim()
                            .isNotEmpty) {
                          customerCareController.tags.add(
                            customerCareController.tagsController.text.trim(),
                          );
                        }
                        customerCareController.tagsController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: customerCareController.tags.isEmpty
                            ? lightGrey
                            : primaryGreen,
                      ),
                      child: Text("Upload", style: TextStyle(color: black)),
                    ),
                  ],
                ),
                Obx(
                  () => customerCareController.tags.isEmpty
                      ? Row(children: [])
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    spacing: 10,
                                    children: customerCareController.tags
                                        .map(
                                          (tag) => Text(
                                            tag,
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                customerCareController.tags.clear();
                              },
                              icon: Icon(
                                Icons.clear,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                ),

                SizedBox(height: 20),

                Obx(
                  () => customerCareController.isLoading.value
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: () async {
                            final price =
                                double.tryParse(
                                  customerCareController.priceController.text
                                      .trim(),
                                ) ??
                                0;
                            final discountPercentage =
                                double.tryParse(
                                  customerCareController
                                      .discountPercentageController
                                      .text
                                      .trim(),
                                ) ??
                                0;
                            final stockCount =
                                int.tryParse(
                                  customerCareController
                                      .stockCountController
                                      .text
                                      .trim(),
                                ) ??
                                -1; // -1 catches empty/invalid input

                            if (customerCareController.nameController.text
                                    .trim()
                                    .isEmpty ||
                                customerCareController
                                    .descriptionController
                                    .text
                                    .trim()
                                    .isEmpty ||
                                price <= 0 ||
                                discountPercentage < 0 ||
                                customerCareController.imageFiles.isEmpty ||
                                customerCareController.categoryController.text
                                    .trim()
                                    .isEmpty ||
                                customerCareController
                                    .subCategoryController
                                    .text
                                    .trim()
                                    .isEmpty ||
                                customerCareController
                                    .subSubCategoryController
                                    .text
                                    .trim()
                                    .isEmpty ||
                                customerCareController.brandController.text
                                    .trim()
                                    .isEmpty ||
                                customerCareController
                                    .snapStoreNameController
                                    .text
                                    .trim()
                                    .isEmpty ||
                                stockCount < 0 ||
                                customerCareController.sizes.isEmpty ||
                                customerCareController.tags.isEmpty) {
                              return log("Please fill all the fields.");
                            }

                            await customerCareController.uploadProductImages();
                            log("${customerCareController.productImages}");

                            if (customerCareController
                                .productImages
                                .isNotEmpty) {
                              await customerCareController.createProduct(
                                name: customerCareController.nameController.text
                                    .trim(),
                                description: customerCareController
                                    .descriptionController
                                    .text
                                    .trim(),
                                price: price,
                                discountPercentage: discountPercentage,
                                images: List<String>.from(
                                  customerCareController.productImages,
                                ),
                                category: customerCareController
                                    .categoryController
                                    .text
                                    .trim(),
                                subCategory: customerCareController
                                    .subCategoryController
                                    .text
                                    .trim(),
                                subSubCategory: customerCareController
                                    .subSubCategoryController
                                    .text
                                    .trim(),
                                brand: customerCareController
                                    .brandController
                                    .text
                                    .trim(),
                                snapStoreName: customerCareController
                                    .snapStoreNameController
                                    .text
                                    .trim(),
                                stockCount: stockCount,
                                sizes: customerCareController.sizes,
                                colors: customerCareController.colors,
                                tags: customerCareController.tags,
                              );
                            } else {
                              log(
                                "customerCareController.productImages is empty!",
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                          ),
                          child: Text("Submit", style: TextStyle(color: black)),
                        ),
                ),

                SizedBox(height: 70),
              ],
            ),
          ),

          //
          //

          //
          //
          //

          // child: Obx(() {
          //   return ListView.builder(
          //     padding: EdgeInsets.only(bottom: 80),
          //     itemCount: customerCareController.customerCareMsgList.length,
          //     itemBuilder: (context, index) {
          //       return ChatBubble(context, customerCareController, index);
          //     },
          //   );
          // }),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: MediaQuery.of(context).size.width / 1.22,
              decoration: BoxDecoration(
                color: extraLightGrey,
                border: BoxBorder.all(width: 1, color: primaryNormalGreen),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Flexible(
                      child: TextField(
                        style: TextStyle(
                          color: black,
                          fontFamily: "Outfit and isf",
                        ),
                        decoration: InputDecoration(
                          counterText: "",
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintText: "Message",
                          hintStyle: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        minLines: 1,
                        maxLines: 5,
                        maxLength: 2000,
                        keyboardType: TextInputType.multiline,
                      ),
                    ),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {},
                      child: Icon(Icons.camera_alt_outlined, color: greyBlack),
                    ),
                    SizedBox(width: 10),
                    InkWell(onTap: () {}, child: Icon(Icons.image_outlined)),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {},
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(Icons.send, color: white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
