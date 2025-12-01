// lib/core/view_models/orders_provider.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:owner/core/services/category_api.dart';

class OrdersProvider with ChangeNotifier {
  final ApiService _apiService;
  final StreamController<List<Map<String, dynamic>>> _ordersController =
      StreamController.broadcast();

  OrdersProvider(this._apiService) {
    _loadOrders();
  }

  Stream<List<Map<String, dynamic>>> get ordersWithUsers =>
      _ordersController.stream;

  Future<void> _loadOrders() async {
    try {
      final data = await _apiService.getOrdersWithUsers();
      _ordersController.add(data);
    } catch (e) {
      _ordersController.addError(e);
    }
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      await _apiService.updateOrderStatus(orderId, newStatus);
      await _loadOrders(); // إعادة تحميل البيانات بعد التحديث
    } catch (e) {
      throw Exception('فشل تحديث الحالة: $e');
    }
  }

  @override
  void dispose() {
    _ordersController.close();
    super.dispose();
  }
}
