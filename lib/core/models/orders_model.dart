// class OrderModel {
//   final String orderId;
//   String status;
//   final double totalAmount;
//   final String createdAt;
//   final List<ProductModel> products;
//   final String userId;
//
//   OrderModel({
//     required this.orderId,
//     required this.status,
//     required this.totalAmount,
//     required this.createdAt,
//     required this.products,
//     required this.userId,
//   });
//
//   factory OrderModel.fromJson(Map<String, dynamic> json) {
//     return OrderModel(
//       orderId: json['orderId'] ?? '',
//       status: json['status'] ?? 'Pending',
//       totalAmount: (json['totalAmount'] ?? 0.0).toDouble(),
//       createdAt: json['createdAt'] ?? '',
//       userId: json['userId'] ?? '',
//       products: (json['products'] as List<dynamic>?)
//           ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
//           .toList() ??
//           [],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'orderId': orderId,
//       'status': status,
//       'totalAmount': totalAmount,
//       'createdAt': createdAt,
//       'userId': userId,
//       'products': products.map((p) => p.toJson()).toList(),
//     };
//   }
// }

class OrdersModel {
  final String orderId;
  final String customerId;
  final DateTime orderDate;
  final int totalItemsOrdered;
  final double totalAmount;
  final String paymentStatus;
  final String status;
  final String createdAt;
  final String updatedAt;
  final List<Product> products;

  OrdersModel({
    required this.orderId,
    required this.customerId,
    required this.orderDate,
    required this.totalItemsOrdered,
    required this.totalAmount,
    required this.paymentStatus,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.products,
  });

  factory OrdersModel.loading() {
    return OrdersModel(
      orderId: '',
      customerId: '',
      orderDate: DateTime.now(),
      totalItemsOrdered: 0,
      totalAmount: 0,
      paymentStatus: '',
      status: '',
      createdAt: '',
      updatedAt: '',
      products: [],
    );
  }

  // Convert JSON to OrdersModel
  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    return OrdersModel(
      orderId: json['orderId'],
      customerId: json['customerId'],
      orderDate: DateTime.parse(json['orderDate']),
      totalItemsOrdered: json['totalItemsOrdered'],
      totalAmount: json['totalAmount'].toDouble(),
      paymentStatus: json['paymentStatus'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      products: (json['products'] as List)
          .map((item) => Product.fromJson(item))
          .toList(),
    );
  }

  // Convert OrdersModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'orderDate': orderDate.toIso8601String(),
      'totalItemsOrdered': totalItemsOrdered,
      'totalAmount': totalAmount,
      'paymentStatus': paymentStatus,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'products': products.map((item) => item.toJson()).toList(),
    };
  }
}

class Product {
  final String productId;
  final String productName;
  final int quantity;
  final double pricePerUnit;
  final double totalPriceForThisItem;

  Product({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.pricePerUnit,
    required this.totalPriceForThisItem,
  });

  // Convert JSON to Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['productId'],
      productName: json['productName'],
      quantity: json['quantity'],
      pricePerUnit: json['pricePerUnit'].toDouble(),
      totalPriceForThisItem: json['totalPriceForThisItem'].toDouble(),
    );
  }

  // Convert Product to JSON
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'pricePerUnit': pricePerUnit,
      'totalPriceForThisItem': totalPriceForThisItem,
    };
  }
}
