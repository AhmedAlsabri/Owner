
class OrderModel {
  final int idOrder;
  final int quentity;
  final int idRetrail;
  final String? productName;
  final String? productImage;
  final int idPro;
  late final int price;

  OrderModel({
    required this.idOrder,
    required this.quentity,
    required this.idRetrail,
    this.productName,
    this.productImage,
    required this.idPro,
    required this.price, required int quantity,
  });

  // ✅ تحويل JSON إلى كائن OrderModel
  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
        idOrder: json['idOrder'],
        quentity: json['quentity'],
        idRetrail: json['idRetrail'],
        productName: json['productName'],
        productImage: json['productimag'], // لاحظ تغيير الاسم ليتطابق
        idPro: json['idPro'],
        price: json['price'], quantity: 6 ,
      );

  // ✅ تحويل كائن OrderModel إلى JSON
  Map<String, dynamic> toJson() => {
        'idOrder': idOrder,
        'quentity': quentity,
        'idRetrail': idRetrail,
        'productName': productName,
        'productimag': productImage,
        'idPro': idPro,
        'price': price,
      };

  // ✅ رابط الصورة (اختياري مثل ما سويت في product)
  String get fullImageUrl {
    final String baseUrl = 'http://localhost:5243/';
    if (productImage != null && productImage!.startsWith('images\\')) {
      String formattedPath = productImage!.replaceAll('\\', '/');
      return '$baseUrl$formattedPath';
    }
    return productImage ?? '';
  }
}
