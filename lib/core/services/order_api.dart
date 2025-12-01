import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:owner/core/models/order_model.dart';

class ApiOrderService extends ChangeNotifier {
  final String baseUrl = 'http://localhost:5243/api/orderApi'; // رابط API الخاص بالطلبات

  // ✅ جلب كل الطلبات
  Future<List<Map<String, dynamic>>> fetchOrders() async {
    try {
      final response = await http.get(Uri.parse('http://localhost:5243/api/orderApi/GetAll'));
      print("Orders Response: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData.containsKey('data') && jsonData['data'] is List) {
          return List<Map<String, dynamic>>.from(jsonData['data']);
        } else {
          throw Exception("الاستجابة لا تحتوي على 'data' أو التنسيق غير صحيح.");
        }
      } else {
        throw Exception('فشل في تحميل الطلبات');
      }
    } catch (e) {
      print("خطأ أثناء تحميل الطلبات: $e");
      rethrow;
    }
  }

  // ✅ جلب طلب حسب الـ ID
  Future<Map<String, dynamic>?> fetchOrderById(String orderId) async {
    final response = await http.get(Uri.parse('$baseUrl/GetById/$orderId'));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return null; // الطلب غير موجود
    } else {
      throw Exception('فشل في تحميل الطلب');
    }
  }

  // ✅ حذف طلب
  Future<void> deleteOrder(int id) async {
    print("طلب حذف الطلب ID = $id");
    final response = await http.get(Uri.parse('$baseUrl/DeleteById/$id'));

    if (response.statusCode != 200) {
      throw Exception('فشل في حذف الطلب');
    } else {
      print("تم الحذف بنجاح");
    }
  }

  // ✅ تعديل طلب
  Future<void> updateOrder(Map<String, dynamic> data, int id) async {
    print("تعديل الطلب ID = $id");
    final response = await http.post(
      Uri.parse('$baseUrl/Edit/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('فشل في تعديل الطلب');
    } else {
      print("تم التعديل بنجاح");
    }
  }

  // ✅ إضافة طلب جديد
Future<void> addOrder(OrderModel data) async {
  // print("33333333333333");
  print(data.idOrder);
    print(data.idPro);
  print(data.idRetrail);
  print(data.productImage);
  print(data.fullImageUrl);
  print(data.price);

  print("ffffffffffffrffffffff");
  final response = await http.post(
    Uri.parse('http://localhost:5243/api/orderApi/Add'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(data.toJson()),

  );
print(response.body);
  if (response.statusCode != 200) {
    throw Exception('فشل في تعديل الطلب');
  } else {
    print("تم التعديل بنجاح");
  }
}}

