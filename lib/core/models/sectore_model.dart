
class sectorModel {
  final int idSector;
  String name;
  

  sectorModel({
    required this.idSector,
    required this.name,
   
  });

  // إضافة دالة لتحويل المسار المحلي إلى URL صالح
  
  factory sectorModel.fromJson(Map<String, dynamic> json) => sectorModel(
    idSector: json['idSector'],
    name: json['name'],
   
  );

  Map<String, dynamic> toJson() => {
    'idSector': idSector,
    'name': name,
    
  };
}

