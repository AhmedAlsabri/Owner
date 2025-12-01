class WholesalerUpdateModel {
  final String address;
  final String phone;
  final String nametrading;
  final String userId;
  final String fullname;
  WholesalerUpdateModel({
    required this.address,
    required this.phone,
    required this.nametrading,
    required this.userId,
    required this.fullname,
  });

  factory WholesalerUpdateModel.fromJson(Map<String, dynamic> json) {
    return WholesalerUpdateModel(
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      nametrading: json['nametrading'] ?? '',
      userId: json['userId'] ?? '',
      fullname: json['fullname'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'phone': phone,
      'nametrading': nametrading,
      'userId': userId,
      'fullname': fullname,
    };
  }
}
