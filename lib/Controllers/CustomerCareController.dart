import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapshop/Models/ProductModel.dart';
import 'package:uuid/uuid.dart';

class CustomerCareController extends GetxController {
  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;
  final firestorage = FirebaseStorage.instance;

  final uid = FirebaseAuth.instance.currentUser!.uid;

  // "users/$uid";  // profile picture
  // "chats/$uid";  // support chat image
  // "products";    // product image (admin only)
  // "files";       // general uploads

  RxBool isLoading = false.obs;
  final ImagePicker imagePicker = ImagePicker();
  RxList<String> productImages = <String>[].obs;
  RxList<String> imageFiles = <String>[].obs;
  RxString selectedImagePath = "".obs;
  var uuid = Uuid();

  RxList customerCareMsgList = [
    "hi",
    "how are you",
    "i'm doing greate.",
    "what about you?",
    "great also",
    "ggggg",
    "hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh",
  ].obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountPercentageController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();
  TextEditingController subSubCategoryController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController snapStoreNameController = TextEditingController();
  TextEditingController stockCountController = TextEditingController();
  TextEditingController sizesController = TextEditingController();
  TextEditingController colorsController = TextEditingController();
  TextEditingController tagsController = TextEditingController();

  RxList<String> sizes = <String>[].obs;
  RxList<String> colors = <String>[].obs;
  RxList<String> tags = <String>[].obs;

  // PICK IMAGE
  Future<void> pickImage(ImageSource source) async {
    final XFile? imageFile = await imagePicker.pickImage(
      source: source,
      maxWidth: 1080,
      maxHeight: 1080,
      imageQuality: 80,
    );
    if (imageFile != null) {
      selectedImagePath.value = imageFile.path;
    } else {
      log("ImageFilePath is empty.");
    }
  }

  // Future<String> uploadFileToFirebase(String folder) async {
  //   if (selectedImagePath.value.isEmpty) return "";

  //   isLoading.value = true;
  //   try {
  //     log("size KB: ${File(selectedImagePath.value).lengthSync() ~/ 1024}");
  //     final file = File(selectedImagePath.value);
  //     final extension = selectedImagePath.value.split('.').last;
  //     final fileName = "${DateTime.now().millisecondsSinceEpoch}.$extension";
  //     final ref = firestorage.ref().child("$folder/$fileName");

  //     await ref.putFile(file);
  //     final downloadImageUrl = await ref.getDownloadURL();
  //     productImages.add(downloadImageUrl);
  //     log("downloadImageUrl: $downloadImageUrl");

  //     return "Uploaded";
  //   } catch (e) {
  //     log("uploadFileToFirebase.error: $e");
  //     return "";
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<String> uploadProductImages() async {
    if (imageFiles.isEmpty) {
      log("imageFiles is empty!");
      return "imageFiles is empty!";
    }

    isLoading.value = true;
    try {
      final uploadTask = imageFiles.map((imageFile) async {
        final file = File(imageFile);
        final extension = imageFile.split('.').last;
        final fileName = "${uuid.v4()}.$extension";
        final ref = firestorage.ref().child("products/$fileName");

        log("size KB: ${file.lengthSync() ~/ 1024}");

        final snapshot = await ref.putFile(file);
        return await snapshot.ref.getDownloadURL();
      }).toList();

      productImages.value = await Future.wait(uploadTask);
      log("All images uploaded!");
      return "All images uploaded!";
    } catch (e) {
      log("uploadProductImages.error: $e");
      return "uploadProductImages.error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required double discountPercentage,
    required List<String> images,
    required String category,
    required String subCategory,
    required String subSubCategory,
    required String brand,
    required String snapStoreName,
    required int stockCount,
    required List<String> sizes,
    required List<String> colors,
    required List<String> tags,
  }) async {
    if (name.trim().isEmpty ||
        description.trim().isEmpty ||
        price <= 0 ||
        discountPercentage < 0 ||
        images.isEmpty ||
        category.trim().isEmpty ||
        subCategory.trim().isEmpty ||
        subSubCategory.trim().isEmpty ||
        brand.trim().isEmpty ||
        snapStoreName.trim().isEmpty ||
        stockCount < 0 ||
        sizes.isEmpty ||
        tags.isEmpty) {
      return log("Please fill all the fields.");
    }

    isLoading.value = true;
    final id = uuid.v1();
    try {
      final product = ProductModel(
        id: id,
        name: name,
        description: description,
        price: price,
        discountPercentage: discountPercentage,
        images: images,
        category: category,
        subCategory: subCategory,
        subSubCategory: subSubCategory,
        brand: brand,
        snapStoreName: snapStoreName,
        stockCount: stockCount,
        rating: 0,
        ratingCount: 0,
        reviews: [],
        sizes: sizes,
        colors: colors,
        tags: tags,
        isActive: true,
        isFeatured: false,
        totalSold: 0,
        createdOn: DateTime.now(),
        updatedOn: DateTime.now(),
      );

      await firestore.collection("products").doc(id).set(product.toJson());
      imageFiles.clear();
      productImages.clear();
      selectedImagePath.value = "";
      log("Product uploaded!");
    } catch (e) {
      log("createProduct().error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
