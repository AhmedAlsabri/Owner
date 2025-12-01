import 'dart:io';

import 'package:owner/core/models/category_model.dart';
import 'package:owner/core/models/section_Model.dart';
import 'package:owner/core/services/category_api.dart';

class categores_repository {
  final ApiService _apiService = ApiService();

Future<List<CategoryModel>> fetchProducts() async {
  try {
    final products = await _apiService.fetchProducts();
    print("after function");
    return products.map((product) => CategoryModel.fromJson(product)).toList();
  } catch (e) {
    print("Error: $e");
    return [];
  }
}

Future<List<SectionModel>> fetchsection() async {
  try {
    final products = await _apiService.fetchsections();
    print("after function");
    return products.map((product) => SectionModel.fromJson(product)).toList();
  } catch (e) {
    print("Error: $e");
    return [];
  }
}

  Future< CategoryModel?> fetchProductById(String productId) async {
    final product = await _apiService.fetchProductById(productId);
    return product != null ?  CategoryModel.fromJson(product) : null;
  }

  Future<void> deletecat(int id) async {
    print("catId from categores Page= $id");
    await _apiService.deletecat(id);
  }

  Future<void> updatecatgory(  data,  id) async {
         print("------------------------------------------====");

    await _apiService.updatecat(data, id);
    
     print("------------------------------------------====");

  }

  Future<void> addProduct( data,File img) async {
        print('2222222222222222222222');
        print(img);

    await _apiService.addProduct(data,img);
  }
}
