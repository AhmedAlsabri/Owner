

class WholesalerModel {
  int idWho;
  String address;
  String? phone;
  String nametrading;
  String logo;
  String recordImg;
  String userId;
  int idSector;
  String fullname;
  String email;

  WholesalerModel({
    required this.idWho,
    required this.address,
    required this.phone,
    required this.nametrading,
    required this.logo,
    required this.recordImg,
    required this.userId,
    required this.idSector,
    required this.fullname,
    required this.email,

  });

  // دالة لتحويل مسار اللوجو إلى URL صالح
  String get fullLogoUrl {
    final String baseUrl = 'http://localhost:5243/';
    return logo.replaceAll('\\', '/').startsWith('images/')
        ? '$baseUrl${logo.replaceAll('\\', '/')}'
        : logo;
  }

  // دالة لتحويل مسار recordImg إلى URL صالح
  String get fullRecordImgUrl {
    final String baseUrl = 'http://localhost:5243/';
    return recordImg.replaceAll('\\', '/').startsWith('images/')
        ? '$baseUrl${recordImg.replaceAll('\\', '/')}'
        : recordImg;
  }

  factory WholesalerModel.fromJson(Map<String, dynamic> json) => WholesalerModel(
        idWho: json['idWho'],
        address: json['address'],
        phone: json['phone'],
        nametrading: json['nametrading'],
        logo: json['logo'],
        recordImg: json['recordImg'],
        userId: json['userId'],
        idSector: json['idSector'],
        fullname: json['fullname'],
        email: json['email'],

      );

  Map<String, dynamic> toJson() => {
        'idWho': idWho,
        'address': address,
        'phone': phone,
        'nametrading': nametrading,
        'logo': logo,
        'recordImg': recordImg,
        'userId': userId,
        'idSector': idSector,
        'fullname': fullname,
        'email': email,

      };
}
