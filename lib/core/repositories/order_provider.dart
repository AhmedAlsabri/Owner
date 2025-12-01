
import 'package:flutter/material.dart';
import 'package:owner/core/models/order_model.dart';
import 'package:owner/core/services/order_api.dart';

class OrdersRepository  extends ChangeNotifier  {
  final ApiOrderService _apiService = ApiOrderService();

  // ✅ جلب جميع الطلبات
  Future<List<OrderModel>> fetchOrders() async {
    try {
      final orders = await _apiService.fetchOrders();
      print("Fetched Orders Successfully");
      return orders.map((order) => OrderModel.fromJson(order)).toList();
    } catch (e) {
      print("Error fetching orders: $e");
      return [];
    }
  }

  // ✅ جلب طلب معين حسب ID
  Future<OrderModel?> fetchOrderById(String orderId) async {
    final order = await _apiService.fetchOrderById(orderId);
    return order != null ? OrderModel.fromJson(order) : null;
  }

 

  // ✅ تحديث طلب
  Future<void> updateOrder(dynamic data, int id) async {
    print("Updating Order with ID = $id");
    await _apiService.updateOrder(data, id);
  }

  // ✅ إضافة طلب جديد
  Future<void> addOrder(OrderModel data) async {
    print("Adding new Order");
    await _apiService.addOrder(data);
  }
}
