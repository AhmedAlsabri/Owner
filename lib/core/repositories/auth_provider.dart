// import 'package:flutter/cupertino.dart';
// import 'package:owner/core/models/user_model.dart';
// import 'package:owner/core/view_models/picture_provider.dart';
// import 'package:owner/core/view_models/user_data_provider.dart';

// class AuthProvider with ChangeNotifier {
//   bool _isLoggedIn = false;

//   bool get isLoggedIn => _isLoggedIn;

//   Future<void> signUp({
//     required String email,
//     required String password,
//     required WholesalerModel wholesaler,
//   }) async {
//     try {
//       // هنا يمكنك إضافة منطق تسجيل المستخدم باستخدام API محلي أو قاعدة بيانات SQLite
//       // مثال:
//       final response = await ApiService().signUp(email: email, password: password, wholesaler: wholesaler);
//        if (response.success) {
//         _isLoggedIn = true;
//         notifyListeners();
//       }

//       // إذا كان حقل logo يحتوي على مسار للصورة، نقوم بتحميلها وتحديث قيمة logo
//       WholesalerModel updatedWholesaler = wholesaler;
//       if (wholesaler.logo.isNotEmpty) {
//         final imageUploader = PicturesProvider();
//         final newLogoUrl = await imageUploader.uploadSinglePicture(
//           fileLocationinDevice: wholesaler.logo,
//         );
//         // إنشاء نسخة جديدة من Wholesaler مع تحديث حقل logo
//         updatedWholesaler = WholesalerModel(
//           idWho: wholesaler.idWho,
//           address: wholesaler.address,
//           phone: wholesaler.phone,
//           nametrading: wholesaler.nametrading,
//           logo: newLogoUrl,
//           recordImg: wholesaler.recordImg,
//           userId: wholesaler.userId,
//           idSector: wholesaler.idSector,
//           products: wholesaler.products,
//         );
//         notifyListeners();
//       }

//       await UserDataProvider().uploadUserData(updatedWholesaler);
//       _isLoggedIn = true;
//       notifyListeners();
//     } finally {
//       notifyListeners();
//     }
//   }

//   Future<void> signIn({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       // هنا يمكنك إضافة منطق تسجيل الدخول باستخدام API محلي أو قاعدة بيانات SQLite
//       // مثال:
//       final response = await ApiService().signIn(email: email, password: password);
//       if (response.success) {
//         _isLoggedIn = true;
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception(e.toString());
//     } finally {
//       notifyListeners();
//     }
//   }

//   // Google sign in
//   Future<void> googleSignIn() async {
//     try {
//       // هنا يمكنك إضافة منطق تسجيل الدخول باستخدام Google Sign-In مع API محلي
//       // مثال:
//       final response = await ApiService().googleSignIn();
//       if (response.success) {
//         _isLoggedIn = true;
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception(e.toString());
//     } finally {
//       notifyListeners();
//     }
//   }

//   // Reset Password
//   Future<void> resetPassword({required String email}) async {
//     try {
//       // هنا يمكنك إضافة منطق إعادة تعيين كلمة المرور باستخدام API محلي
//       // مثال:
//       final response = await ApiService().resetPassword(email: email);
//       if (response.success) {
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception(e.toString());
//     } finally {
//       notifyListeners();
//     }
//   }

//   Future<void> signOut(BuildContext context) async {
//     try {
//       // هنا يمكنك إضافة منطق تسجيل الخروج باستخدام API محلي
//       // مثال:
//       final response = await ApiService().signOut();
//       if (response.success) {
//         _isLoggedIn = false;
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception(e.toString());
//     } finally {
//       notifyListeners();
//     }
//   }
// }
