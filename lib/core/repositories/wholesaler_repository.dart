import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:owner/core/models/sectore_model.dart';
import 'package:owner/core/models/sigin_up_model.dart';
import 'package:owner/core/models/updateUser_model.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/services/wholesaler_api.dart';
// import 'package:owner/core/view_models/picture_provider.dart';
// import 'package:owner/core/view_models/user_data_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


// هذا الكلاس يجمع بين عمليات إدارة التجار (CRUD) والمصادقة (Auth)
class WholesalerProvider with ChangeNotifier {
  

  final WholesalerApi _apiService = WholesalerApi();
  bool _isLoggedIn = false;
  int idwhoseler=0;
  String namewhoseler='';
    String logoewhoseler='';

  bool get isLoggedIn => _isLoggedIn;

  // -------------------- عمليات على التجار --------------------

  // جلب جميع التجار
  Future<List<WholesalerModel>> fetchWholesalers(int wholesalerId) async {
    try {
      final wholesalersData = await _apiService.fetchWholesalers(  wholesalerId);
      return wholesalersData
          .map((data) => WholesalerModel.fromJson(data))
          .toList();
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  // جلب تاجر بواسطة ID
  Future<WholesalerUpdateModel?> fetchWholesalerById(int wholesalerId) async {
   
    final data = await _apiService.fetchWholesalerById(wholesalerId);
    
    return data != null ? WholesalerUpdateModel.fromJson(data) : null;
  }

  // حذف تاجر
  Future<void> deleteWholesaler(int id) async {
    await _apiService.deleteWholesaler(id);
  }

  // تعديل بيانات تاجر
  Future<void> updateWholesaler(WholesalerUpdateModel wholesaler , int id) async {
    await _apiService.updateWholesaler(wholesaler, id);
  }
//------------------ عمليات المصادقة --------------------

  // تسجيل حساب جديد
  Future<void> signUp( SignUpModel data,File logo,File img) async {
    try {
     
      // طلب التسجيل من API
      final response = await _apiService.signUp( data.toJson(), logo,img);

      // التحقق من نجاح التسجيل
      // if (response.success) {
      //   _isLoggedIn = true;
      //   notifyListeners();
      // }
    } finally {
      notifyListeners();
    }
  }

Future<List<sectorModel>> fetchsector() async {
  try {
    final products = await _apiService.fetchsector();
    print("after function");
    return products.map((product) => sectorModel.fromJson(product)).toList();
  } catch (e) {
    print("Error: $e");
    return [];
  }
}

 Future<void> retrieveuserInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
    await prefs1.setInt('idwhoseler',idwhoseler);
   await prefs1.setString('namewhoseler',namewhoseler);
    await prefs1.setString('logoewhoseler',logoewhoseler);


 }
Future<void> signIn({
    required String email,
    required String password,
  }) async {
  try {
    final authResponse = await _apiService.signIn(email: email, password: password);
    
    if (authResponse.success) {

      // طباعة بيانات المستخدم
      if (authResponse.user != null) {
        print("بيانات المستخدم:");
        print("- المعرف: ${authResponse.user!.id}");
        print("- اسم المستخدم: ${authResponse.user!.userName}");
        print("- البريد الإلكتروني: ${authResponse.user!.email}");
         print("- الهاتف: ${authResponse.user!.phoneNumber ?? 'غير محدد'}");
      }

      // طباعة بيانات التاجر إذا كانت موجودة
      if (authResponse.wholesaler != null) {
        print("بيانات التاجر:");
        print("- اسم المتجر: ${authResponse.wholesaler!.nametrading}");
        print("- العنوان: ${authResponse.wholesaler!.address}");
        print("- القطاع: ${authResponse.wholesaler!.idSector}");
       print("- معرف التاجر: ${authResponse.wholesaler!.idWho}");
       print("- اسم التاجججر التاجر: ${authResponse.wholesaler!.fullname}");
            
      logoewhoseler=authResponse.wholesaler!.fullLogoUrl;
      idwhoseler=authResponse.wholesaler!.idWho;
      namewhoseler=authResponse.wholesaler!.fullname;
      retrieveuserInfo();

      }

      _isLoggedIn = true;
      print("تسجيل الدخول ناجح!");
      
      // تخزين بيانات المستخدم/التاجر إذا لزم الأمر
      //_currentUser = authResponse.user;
      //_currentWholesaler = authResponse.wholesaler;
      
    } else {
      throw Exception("فشل تسجيل الدخول: ${authResponse.message}");
    }
  } catch (e) {
    _isLoggedIn = false;
    print("حدث خطأ أثناء تسجيل الدخول: $e");
    throw Exception("حدث خطأ أثناء تسجيل الدخول: ${e.toString()}");
  } finally {
    notifyListeners();
  }
}
  // تسجيل الدخول باستخدام Google
  Future<void> googleSignIn() async {
    try {
      final response = await _apiService.googleSignIn();
      if (response.success) {
        _isLoggedIn = true;
        notifyListeners();
      }
    } catch (e) {
      throw Exception(e.toString());
    } finally {
      notifyListeners();
    }
  }

  // إعادة تعيين كلمة المرور
  Future<void> resetPassword({required String email}) async {
    try {
      final response = await _apiService.resetPassword(email: email);
      if (response.success) {
        notifyListeners();
      }
    } catch (e) {
      throw Exception(e.toString());
    } finally {
      notifyListeners();
    }
  }

  // تسجيل الخروج
  Future<void> signOut(BuildContext context) async {
    try {
      final response = await _apiService.signOut();
      if (response.success) {
        _isLoggedIn = false;
        notifyListeners();
      }
    } catch (e) {
      throw Exception(e.toString());
    } finally {
      notifyListeners();
    }
  }
}
