import 'dart:io';

import 'package:flutter/material.dart';
import 'package:owner/core/models/category_model.dart';
import 'package:owner/core/models/section_Model.dart';
import 'package:owner/core/repositories/categores_repository.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/screens/nav_bar.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categories = [];
  List<SectionModel> sections = [];
  File? _selectedImage;
  String _imagePath = "";
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _editNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // تحميل البيانات من الـ API
  Future<void> _loadData() async {
    sections = await categores_repository().fetchsection();
    categories = await categores_repository().fetchProducts();
    setState(() {});
  }

  // دالة إضافة فئة جديدة
  Future<void> _addCategory(
      String name, int sectionId, String imagePath, File imageFile) async {
    await categores_repository().addProduct({
      'name': name,
      'idsections': sectionId,
      'catImage': imagePath,
    }, imageFile);

    _loadData();
  }

  // دالة تحديث بيانات الفئة
  Future<void> _updateCategory(
      int id, String name, int sectionId, String imagePath) async {
    await categores_repository().updatecatgory({
      'name': name,
      'idsections': sectionId,
      'catImage': imagePath,
    }, id);

    _loadData();
  }

  // دالة حذف فئة
  Future<void> _deleteCategory(int id) async {
    await categores_repository().deletecat(id);
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const NavBar(),
      appBar: AppBar(
        title: const Center(child: Text("الفئات")),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                Navigator.pushNamed(context, RouteName.searchScreen),
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            // زر الإضافة
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text("إضافة فئة"),
                  onPressed: _showAddDialog,
                ),
              ),
            ),
            // عناوين الأعمدة
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                color: Colors.grey[100],
                child: const Row(
                  children: [
                    Expanded(
                        child: Center(
                            child: Text("الاسم",
                                style:
                                    TextStyle(fontWeight: FontWeight.bold)))),
                    Expanded(
                        child: Center(
                            child: Text("الصورة",
                                style:
                                    TextStyle(fontWeight: FontWeight.bold)))),
                    Expanded(
                        child: Center(
                            child: Text("الإجراءات",
                                style:
                                    TextStyle(fontWeight: FontWeight.bold)))),
                  ],
                ),
              ),
            ),
            // قائمة الفئات
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        // عرض الاسم
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(categories[index].name),
                          ),
                        ),
                        // عرض الصورة
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            child: Image.network(
                              categories[index].fullImageUrl,
                              fit: BoxFit.cover,
                              height: 80,
                              width: double.infinity,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image),
                            ),
                          ),
                        ),
                        // الإجراءات (تعديل وحذف)
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                color: Colors.green,
                                onPressed: () =>
                                    _showEditDialog(context, index),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    size: 20, color: Colors.red),
                                onPressed: () => _confirmDelete(context, index),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(RouteName.uploadProductScreen);
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat, // تحديد موقع الزر
    );
  }

  // نافذة إضافة فئة جديدة باستخدام StatefulBuilder لضمان تحديث قيمة اختيار القسم محلياً
  void _showAddDialog() {
    _nameController.clear();
    _selectedImage = null;
    _imagePath = "";
    int? selectedSectionId =
        (sections.isNotEmpty) ? sections.first.idSection : null;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.add),
                  SizedBox(width: 8),
                  Text("إضافة فئة جديدة"),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () async {
                        final path = await MyAlertDialog.imagePicker(context);
                        if (path != null) {
                          setStateDialog(() {
                            _imagePath = path;
                            _selectedImage = File(path);
                          });
                        }
                      },
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: _selectedImage != null
                            ? Image.file(_selectedImage!, fit: BoxFit.cover)
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate),
                                  Text("إضافة صورة"),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'اسم الفئة',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      value: selectedSectionId,
                      decoration: const InputDecoration(
                        labelText: 'اختر القسم',
                        border: OutlineInputBorder(),
                      ),
                      items: sections
                          .map((section) => DropdownMenuItem<int>(
                                value: section.idSection,
                                child: Text(section.name),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedSectionId = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("إلغاء"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {
                    if (_nameController.text.isNotEmpty &&
                        selectedSectionId != null &&
                        _selectedImage != null) {
                      _addCategory(_nameController.text, selectedSectionId!,
                          _imagePath, _selectedImage!);
                      Navigator.pop(context);
                    }
                  },
                  child:
                      const Text("حفظ", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  // نافذة تعديل الفئة مع StatefulBuilder لضمان أن اختيار القسم يمكن تحديثه بشكل محلي
  void _showEditDialog(BuildContext context, int index) {
    _editNameController.text = categories[index].name;
    int? selectedSectionId = categories[index].idsections;
    _imagePath = categories[index].catImage;
    _selectedImage = null;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
              title: const Text("تعديل الفئة"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () async {
                        final path = await MyAlertDialog.imagePicker(context);
                        if (path != null) {
                          setStateDialog(() {
                            _imagePath = path;
                            _selectedImage = File(path);
                          });
                        }
                      },
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: _imagePath.isNotEmpty
                            ? Image.network(
                                categories[index].fullImageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.image),
                              )
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate),
                                  Text("تغيير الصورة"),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _editNameController,
                      decoration: const InputDecoration(
                        labelText: 'اسم الفئة',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      value: selectedSectionId,
                      decoration: const InputDecoration(
                        labelText: 'القسم',
                        border: OutlineInputBorder(),
                      ),
                      items: sections
                          .map((section) => DropdownMenuItem<int>(
                                value: section.idSection,
                                child: Text(section.name),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedSectionId = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("إلغاء"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () {
                    if (_editNameController.text.isNotEmpty &&
                        selectedSectionId != null) {
                      _updateCategory(
                          categories[index].idcategories,
                          _editNameController.text,
                          selectedSectionId!,
                          _imagePath);
                      Navigator.pop(context);
                    }
                  },
                  child:
                      const Text("حفظ", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  // تأكيد عملية الحذف
  void _confirmDelete(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text("تأكيد الحذف"),
          content: Text("هل تريد حذف ${categories[index].name}؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("لا"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                _deleteCategory(categories[index].idcategories);
                Navigator.pop(context);
              },
              child: const Text("نعم", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
