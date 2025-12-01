// class OrderItem {
//   final String productName;
//   final int quantity;
//   double? price;

//   OrderItem({
//     required this.productName,
//     required this.quantity,
//     this.price,
//   });

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       productName: json['productName'],
//       quantity: json['quantity'],
//       price: json['price']?.toDouble(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'productName': productName,
//       'quantity': quantity,
//       'price': price,
//     };
//   }
// }
