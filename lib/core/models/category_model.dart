
class CategoryModel {
  final int idcategories;
  String name;
  final String catImage;
  final int idsections;

  CategoryModel({
    required this.idcategories,
    required this.name,
    required this.catImage,
    required this.idsections,
  });

  // إضافة دالة لتحويل المسار المحلي إلى URL صالح
  String get fullImageUrl {
    final String baseUrl = 'http://localhost:5243/'; // استبدل بهذا الرابط الصحيح للخادم
    if (catImage.startsWith('images\\')) {
      // استبدال \ بـ /
      String formattedPath = catImage.replaceAll('\\', '/');
      return '$baseUrl$formattedPath';
    }
    return catImage; // إذا كان المسار بالفعل يحتوي على URL كامل
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    idcategories: json['idcategories'],
    name: json['name'],
    catImage: json['catImage'],
    idsections: json['idsections'],
  );

  Map<String, dynamic> toJson() => {
    'idcategories': idcategories,
    'name': name,
    'catImage': catImage,
    'idsections': idsections,
  };
}



  List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        idcategories: 1,idsections: 1,
          name: 'هواتف', catImage: 'assets/images/categories/phone.png'),
                CategoryModel(
        idcategories: 1,idsections: 1,
          name: 'هواتف8', catImage: 'assets/images/categories/phone.png')
    ];
  }

