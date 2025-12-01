
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/services/prduct_api.dart';


class ProductsProvider extends ChangeNotifier {
  final PrductApi _apiService = PrductApi();
  List<ProductModel> _products = [];

  List<ProductModel> get products => _products;

  get fetchProductsStream => null;

  // جلب قائمة المنتجات
  Future<List<ProductModel>> fetchProducts() async {
    final products = await _apiService.fetchProducts();
    return products.map((product) => ProductModel.fromJson(product)).toList();
  }

  // جلب منتج معين بواسطة ID
   Future<List<ProductModel?>> fetchProductById(int productId) async {
   List<ProductModel> fetchproducct = [];

    fetchproducct = await _apiService.fetchProductById(productId);
    print("5555555555555555555555555555555555555555555555555555555555555");
   print(fetchproducct);
    return fetchproducct ;
  }

  // حذف منتج
  Future<void> deleteProduct({
    required int id, // الوسيط الإلزامي
    //required String imagePath, // وسيط إضافي
  }) async {
    await _apiService.deleteProduct(id);
    notifyListeners();
  }
  // تحديث منتج
  Future<void> updateProduct(ProductModel data, int id) async {
    print("44444444444444444444444444444444");
    print(data.fullImageUrl);
    print(data.idCateg);
    print(data);
    await _apiService.updateProduct(data.toJson(), id);
    notifyListeners();
  }

  // إضافة منتج جديد
  Future<void> addProduct(ProductModel data,File img) async {
  //  // print("8888888888888888888888888888899999999999999999999999999998");
  //   print(data.idCateg);

    await _apiService.addProduct(data.toJson(),img);
    notifyListeners();
  }
}
