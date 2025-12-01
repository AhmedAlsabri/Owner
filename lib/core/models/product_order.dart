class ProductOrder {
  final String name;
  final int quantity;
  double? price; // السعر يتم إدخاله من قبل تاجر الجملة

  ProductOrder({
    required this.name,
    required this.quantity,
    this.price,
  });
}

class ChatMessage {
  final String sender; // 'wholesaler' or 'retailer'
  final String? text;
  final List<ProductOrder>? orderTable;
  final DateTime timestamp;

  ChatMessage({
    required this.sender,
    this.text,
    this.orderTable,
    required this.timestamp,
  });
}
