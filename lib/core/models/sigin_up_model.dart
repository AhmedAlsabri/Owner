class SignUpModel {
  String? address;
  String? phone;
  String? nametrading;
  String logo;
  String recordImg;
  int? idSector;
  String? fullname;
  String? email;
  String? password;

  SignUpModel({
    this.address,
    this.phone,
    this.nametrading,
       // required this.prodImage,

   required   this.logo,
    required  this.recordImg,
    this.idSector,
    this.fullname,
    this.email,
    this.password,
  });

  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    return SignUpModel(
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      nametrading: json['nametrading'] as String?,
      logo: json['logo'] as String,
      recordImg: json['recordImg'] as String,
      idSector: json['idSector'] as int?,
      fullname: json['fullname'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'phone': phone,
      'nametrading': nametrading,
      'logo': logo,
      'recordImg': recordImg,
      'idSector': idSector,
      'fullname': fullname,
      'email': email,
      'password': password,
    };
  }
}
