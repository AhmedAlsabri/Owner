import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:owner/core/models/updateUser_model.dart';
import 'package:owner/core/models/user_model.dart';
class WholesalerApi {
  final String baseUrl ='http://localhost:5243/api/WholesalerApi';
  

  // ================ Wholesaler APIs ================ //

  Future<List<Map<String, dynamic>>> fetchWholesalers( int wholesalerId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/GetAll/$wholesalerId'));
      
      print("Wholesalers API Response: ${response.body}");
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        if (jsonData.containsKey('data') && jsonData['data'] is List) {
          return List<Map<String, dynamic>>.from(jsonData['data']);
        }
        throw Exception("Invalid response format: Missing 'data' key");
      }
      throw Exception('Failed to fetch wholesalers: ${response.statusCode}');
    } catch (e) {
        throw Exception('Failed to fetch wholesalers: ${e}');

    }
  }

  Future<Map<String, dynamic>?> fetchWholesalerById(int wholesalerId) async {
    final response = await http.get(Uri.parse('$baseUrl/Edit/$wholesalerId'));
    if (response.statusCode != 200){ 
       print("3333333333333rrrrrr333333333333333333333333333");
    print(response.body);
    return json.decode(response.body);
    }
    
   else{
    throw Exception('Failed to fetch wholesaler: ${response.statusCode}');

   }
  }

  Future<void> deleteWholesaler(int id) async {
    final response = await http.post(Uri.parse('$baseUrl/DeleteById/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete wholesaler: ${response.statusCode}');
    }
    print("Wholesaler deleted successfully");
  }

  Future<void> updateWholesaler(WholesalerUpdateModel data, int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Edit/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update wholesaler: ${response.statusCode}');
    }
    print("Wholesaler updated successfully");
  }

  Future<void> addWholesaler(Map<String, dynamic> data, File logoImg, File recordImg) async {
    final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/Add'))
      ..files.add(await http.MultipartFile.fromPath('logoFile', logoImg.path))
      ..files.add(await http.MultipartFile.fromPath('recordFile', recordImg.path))
      ..fields['entity'] = json.encode(data);

    final response = await request.send();
    if (response.statusCode != 200) {
      throw Exception('Failed to add wholesaler: ${response.statusCode}');
    }
    print("Wholesaler added successfully");
  }

  // ================ Auth APIs ================ //
Future<AuthResponse> signUp(Map<String, dynamic> data, File logo, File recordImg) async {
  final uri = Uri.parse('http://localhost:5243/api/WholesalerApi/Add');
  final request = http.MultipartRequest('POST', uri);

  // تحويل بيانات المنتج/التاجر إلى JSON وإضافتها كـ field باسم "entity"
  request.fields['entity'] = json.encode(data);

  // إضافة ملف الشعار (logoFile)
  request.files.add(await http.MultipartFile.fromPath('logoFile', logo.path));

  // إضافة ملف صورة السجل التجاري (recordImgFile)
  request.files.add(await http.MultipartFile.fromPath('recordImgFile', recordImg.path));

  final streamedResponse = await request.send();
  if (streamedResponse.statusCode == 200) {
    final responseData = await streamedResponse.stream.bytesToString();
    return AuthResponse.fromJson(json.decode(responseData));
  }
  throw Exception('Signup failed: ${streamedResponse.statusCode}');
}

  // Future<AuthResponse>signUp(Map<String, dynamic> data,File logo,File img) async {
  

  //    final response = await http.post(
  //      Uri.parse('http://localhost:5243/api/WholesalerApi/Add'),
  //      headers: {'Content-Type': 'application/json'},
  //      body: json.encode(data),
  //   );
  //    if (response.statusCode == 200)
  //    return AuthResponse.fromJson(json.decode(response.body));
  //   //  print("====================PPPPPPP=============================");

  //    throw Exception('Signup failed: ${response.statusCode}');
  // }

Future<List<Map<String, dynamic>>> fetchsector() async {
  try {
    final response = await http.get(Uri.parse('http://localhost:5243/api/sectorApi/GetAll'));
  
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData.containsKey('data') && jsonData['data'] is List) {
        return List<Map<String, dynamic>>.from(jsonData['data']);
      } else {
        throw Exception("الاستجابة لا تحتوي على مفتاح 'data' أو التنسيق غير صحيح.");
      }
    } else {
      throw Exception('Failed to load products');
    }
  } catch (e) {
    print("Error in fetching products: $e");
    rethrow; // لإعادة طرح الاستثناء
  }
}

Future<AuthResponse> signIn({
  required String email,
  required String password,
}) async {
  print("====== محاولة تسجيل الدخول ======");
  print("البريد الإلكتروني: $email");

 try {
    final response = await http.post(
      Uri.parse('http://localhost:5243/api/loginapi'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'Email': email, 'Password': password}),
    );


    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      
      final authResponse = AuthResponse.fromJson(responseData);

      
      return authResponse;
    } else {
      throw Exception('فشل تسجيل الدخول: ${response.statusCode}');
    }
  } catch (e) {
    print("حدث خطأ في تسجيل الدخول: $e");
    rethrow;
  }
}
  // Future<AuthResponse> signIn({
  //   required String email,
  //   required String password,
  // }) async {
  //           print("=======================EEEEEE==========================");

  //   final response = await http.post(
  //     Uri.parse('http://localhost:5243/api/loginapi'),
  //     headers: {'Content-Type': 'application/json'},
  //     body: json.encode({'email': email, 'password': password}),
  //   ); 
  //      // final item=json.decode(response.body);

  //   if (response.statusCode == 200)
  //   return AuthResponse.fromJson(json.decode(response.body));
  //   throw Exception('Login failed: ${response.statusCode}');
  // }

  Future<AuthResponse> googleSignIn() async {
    final response = await http.post(
      Uri.parse('$baseUrl/GoogleSignIn'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) return AuthResponse.fromJson(json.decode(response.body));
    throw Exception('Google sign-in failed: ${response.statusCode}');
  }

  Future<AuthResponse> resetPassword({required String email}) async {
    final response = await http.post(
      Uri.parse('$baseUrl/ResetPassword'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email}),
    );
    if (response.statusCode == 200) return AuthResponse.fromJson(json.decode(response.body));
    throw Exception('Password reset failed: ${response.statusCode}');
  }

  Future<AuthResponse> signOut() async {
    final response = await http.post(
      Uri.parse('$baseUrl/SignOut'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) return AuthResponse.fromJson(json.decode(response.body));
    throw Exception('Signout failed: ${response.statusCode}');
  }
}
class AuthResponse {
  final bool success;
  final String message;
  final UserData? user;
  final WholesalerModel? wholesaler;

  AuthResponse({
    required this.success,
    required this.message,
    this.user,
    this.wholesaler,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'] ?? false,
      message: json['massage'] ?? json['message'] ?? '',
      user: json['data']?['user'] != null 
          ? UserData.fromJson(json['data']['user'])
          : null,
      wholesaler: json['data']?['wholesaler'] != null
          ? WholesalerModel.fromJson(json['data']['wholesaler'])
          : null,
    );
  }
}
class UserData {
  final String id;
  final String userName;
  final String email;
  final String? phoneNumber;

  UserData({
    required this.id,
    required this.userName,
    required this.email,
    this.phoneNumber,
  });
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'],
    );
  }

}