
class SectionModel {
  final int idSection;
  String name;
  

  SectionModel({
    required this.idSection,
    required this.name,
   
  });

  // إضافة دالة لتحويل المسار المحلي إلى URL صالح
  
  factory SectionModel.fromJson(Map<String, dynamic> json) => SectionModel(
    idSection: json['idSection'],
    name: json['name'],
   
  );

  Map<String, dynamic> toJson() => {
    'idSection': idSection,
    'name': name,
    
  };
}

