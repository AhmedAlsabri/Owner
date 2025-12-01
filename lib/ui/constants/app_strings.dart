// lib/ui/constants/app_constants.dart
import 'package:flutter/material.dart';

class AppStrings {
  // النصوص العامة
  static const String appName = 'نظام إدارة الطلبات';
  static const String orders = 'الطلبات';
  static const String noOrders = 'لا توجد طلبات متاحة';

  // حالات الطلب
  static const String pending = 'قيد الانتظار';
  static const String received = 'مستلم';
  static const String confirmed = 'تم التأكيد';
  static const String delivered = 'تم التسليم';
  static const String onTheWay = 'في الطريق';

  // تفاصيل الطلب
  static const String orderStatus = 'حالة الطلب';
  static const String totalAmount = 'المبلغ الإجمالي';
  static const String orderDate = 'تاريخ الطلب';
  static const String customerPhone = 'هاتف العميل';
  static const String shippingAddress = 'عنوان التسليم';
  static const String items = 'الكمية';
  static const String pricePerUnit = 'السعر للوحدة';
}

class AppIcons {
  static const IconData person = Icons.person_outline;
  static const IconData status = Icons.assignment_outlined;
  static const IconData money = Icons.attach_money;
  static const IconData calendar = Icons.calendar_month_outlined;
  static const IconData phone = Icons.phone_android;
  static const IconData address = Icons.location_on_outlined;
}
