import 'package:flutter/cupertino.dart';
import 'package:owner/core/models/updateUser_model.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/services/wholesaler_api.dart';

class UserDataProvider with ChangeNotifier {
  // تمت إزالة FirebaseAuth و FirebaseFirestore
  final WholesalerApi _apiService = WholesalerApi();
  // دالة لجلب بيانات المستخدم بشكل مؤقت
  List<WholesalerUpdateModel> _products = [];

  List<WholesalerUpdateModel> get data => _products;

  get fetchProductsStream => null;

Future<List<WholesalerModel>> fetchWholesalers(int id) async {
    try {
      final data = await _apiService.fetchWholesalers(id);
      print('--------------------------------ooooooooooo--------------');
      print(data);
      return data
          .map((data) => WholesalerModel.fromJson(data))
          .toList();
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }
  Stream<WholesalerModel> fetchUserData() async* {
    // هنا نق وم بإرجاع نموذج Wholesaler افتراضي
    yield WholesalerModel(
      idWho: 1014,
      address: '',
      phone: "",
      nametrading: '',
      logo: '',
      recordImg: '',
      userId: "",
      idSector: 1,
     fullname: ''
     , email: '',

    );
  }

 Future<WholesalerUpdateModel?> fetchWholesalerById(int wholesalerId) async {
    final data = await _apiService.fetchWholesalerById(wholesalerId);
    return data != null ? WholesalerUpdateModel.fromJson(data) : null;
  }
  // دالة لتحميل بيانات المستخدم
  Future<void> uploadUserData(WholesalerModel wholesaler) async {
    try {
      // هنا يمكنك إضافة منطق التحميل باستخدام API محلي أو قاعدة بيانات محلية
      // على سبيل المثال: await ApiService().uploadUserData(wholesaler);
      throw Exception('No Firebase implementation'); // مثال على الخطأ في حالة عدم وجود تنفيذ
    } catch (e) {
      rethrow;
    }
  }

  // دالة لتحديث بيانات المستخدم
  Future<void> updateUserData(WholesalerModel wholesaler) async {
    try {
      // هنا يمكنك إضافة منطق التحديث باستخدام API محلي أو قاعدة بيانات محلية
      notifyListeners(); // إشعار المستمعين بالتحديث
    } catch (e) {
      rethrow;
    }
  }
  

  // بث بيانات المستخدمين
  Stream<List<WholesalerModel>> get usersStream {
    // هنا يتم إرجاع قائمة فارغة مؤقتاً
    return Stream.value([]);
  }
}
