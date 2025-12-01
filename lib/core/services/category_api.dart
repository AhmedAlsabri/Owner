import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl ='http://localhost:5243/api/CategoriesApi'; // Replace with your API base URL
  //final String baseUrl ='http://192.168.60.109/api/CategoriesApi'; // Replace with your API base URL

  // Fetch all products
Future<List<Map<String, dynamic>>> fetchProducts() async {
  try {
    print(baseUrl);
    final response = await http.get(Uri.parse('$baseUrl/GetAll'));
    print("--------------baseUrl-----------------------");
    print(response.body);
    print("--------------iiiiiii-----------------------");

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

Future<List<Map<String, dynamic>>> fetchsections() async {
  try {
    final response = await http.get(Uri.parse('http://localhost:5243/api/sectionApi/GetAll'));
  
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




  // Fetch a single product by ID
  Future<Map<String, dynamic>?> fetchProductById(String productId) async {
    final response = await http.get(Uri.parse('$baseUrl/GetById/$productId'));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return null; // Product not found
    } else {
      throw Exception('Failed to load product');
    }
  }

  // Delete a product
  // Future<void> deleteProduct(String id) async {
  //   final response = await http.delete(Uri.parse('$baseUrl/DeleteById/$id'));

  //   if (response.statusCode != 201) {
  //     throw Exception('Failed to delete product');
  //   }
  // }
   // Delete a cat
  Future<void> deletecat(int id) async {
    print("cateId from api_service page= $id");
    final response = await http.post(Uri.parse('$baseUrl/DeleteById/$id'));
    

    if (response.statusCode != 200) {
      throw Exception('Failed to delete cat');
    }else{
      print(response);
      print("succefull");
    }
  }
//update cat
Future<void> updatecat(Map<String, dynamic> data, int id) async {
  print("------------------------------------------====");
  print(data);
  print(id);
  final response = await http.post(
    Uri.parse('$baseUrl/Edit/$id'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(data),
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to update product');
  }else{
    print("edit the name successful");
  }
}

  
  // Update a product
  Future<void> updateProduct(Map<String, dynamic> data, String id) async {
        print("------------------------------------------====");

    print(data);
      print(id);
    final response = await http.put(
      Uri.parse('$baseUrl/Edit/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }

  // Add a new product
  Future<void> addProduct(Map<String, dynamic> data,File img) async {
   if (img == null) return;

  final uri = Uri.parse('$baseUrl/Add'); // بدون \\images

  final request = http.MultipartRequest('POST', uri);

  // إضافة الصورة
  request.files.add(await http.MultipartFile.fromPath('imgFile', img.path));

  // تحويل البيانات إلى JSON وإضافتها كـ field
  request.fields['entity'] = json.encode(data);

  final response = await request.send();

  if (response.statusCode == 200) {
    final responseData = await response.stream.bytesToString();
    print('Upload successful: $responseData');
  } else {
    print('Upload failed: ${response.statusCode}');
    throw Exception('Failed to upload product');
  }
  }

  // Existing methods for orders and users
  Future<List<Map<String, dynamic>>> getOrdersWithUsers() async {
    await Future.delayed(const Duration(seconds: 1));
    return []; // Replace with actual implementation
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Replace with actual implementation
  }
}
