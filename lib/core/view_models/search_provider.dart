import 'package:flutter/cupertino.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/services/prduct_api.dart';


class SearchProvider with ChangeNotifier {
  SearchProvider() {
    fetchProducts();
  }
  final PrductApi _apiService = PrductApi();

   List<ProductModel> _products = [];

  List<ProductModel> get products => _products;
//  Future<List<ProductModel>> fetchProducts() async {
//     final products = await _apiService.fetchProducts();
//     return products.map((product) => ProductModel.fromJson(product)).toList();
//   }

  // تحميل المنتجات (يمكن تعديلها حسب المصدر الحقيقي للبيانات)
  Future<void> fetchProducts() async {
    try {
      // محاكاة تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));
     final products = await _apiService.fetchProducts();
    _products= products.map((product) => ProductModel.fromJson(product)).toList();
      // _products.addAll([
      //   ProductModel(
      //     idPro: 1,
      //     name: 'منتج 1',
      //     prodImage: 'images\\product1.jpg',
      //     descrption: 'وصف المنتج 1',
      //     unite: 'قطعة',
      //     idCateg: 1,
      //     idWho: 1,
      //   ),
      //   ProductModel(
      //     idPro: 2,
      //     name: 'منتج 2',
      //     prodImage: 'images\\product2.jpg',
      //     descrption: 'وصف المنتج 2',
      //     unite: 'علبة',
      //     idCateg: 2,
      //     idWho: 2,
      //   ),
      // ]);
      notifyListeners();
    } catch (e) {
      print('Error loading products: $e');
    }
  }

  // دالة البحث باستخدام الحقول الموجودة في ProductModel
  List<ProductModel> searchQuery(String query) {
    return _products.where((element) =>
        element.name.toLowerCase().contains(query.toLowerCase()) ||
        element.descrption.toLowerCase().contains(query.toLowerCase()) ||
        element.unite.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}

  Future<void> fetchProducts() async {
    // هنا يمكنك إضافة منطق لجلب المنتجات من API محلي أو قاعدة بيانات SQLite
    // مثال:
    // final products = await ApiService().fetchProducts();
    // _products.addAll(products);
    // notifyListeners();

    // بديل مؤقت: استخدام قائمة فارغة
   
  
}