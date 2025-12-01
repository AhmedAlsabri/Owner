import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:owner/core/models/category_model.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/repositories/categores_repository.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/core/view_models/picture_provider.dart';
import 'package:owner/core/view_models/product_upload_image_provider.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:owner/ui/utils/ui_tools/my_border.dart';
import 'package:owner/ui/utils/ui_tools/my_snackbar.dart';
import 'package:owner/ui/widgets/image_preview.dart';
import 'package:owner/ui/widgets/update_reusable_textField.dart';
import 'package:owner/ui/screens/home.dart';
import 'package:provider/provider.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';
import 'package:uuid/uuid.dart';

class UploadProductScreen extends StatefulWidget {
  const UploadProductScreen({super.key});

  @override
  State<UploadProductScreen> createState() => _UploadProductScreenState();
}

class _UploadProductScreenState extends State<UploadProductScreen> {
  List<CategoryModel> _categories = [];
  late final TextEditingController _nameController;
  late final TextEditingController _unitController; // تغيير من brand إلى unit
  late final TextEditingController _categoryController;
  late final TextEditingController _descriptionController;
    late final TextEditingController _whilController;

  late final FocusNode _nameFocusNode;
  late final FocusNode _unitFocusNode; // تغيير من brand إلى unit
  late final FocusNode _categoryFocusNode;
  late final FocusNode _descriptionFocusNode;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
 int idwhoseler=0;
  init() async {
    _categories = await categores_repository().fetchProducts();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    init();
 retrieveuserInfo();
    _nameController = TextEditingController();
    _unitController = TextEditingController(); // تغيير من brand إلى unit
    _categoryController = TextEditingController();
    _descriptionController = TextEditingController();
     _whilController = TextEditingController();

    _nameFocusNode = FocusNode();
    _unitFocusNode = FocusNode(); // تغيير من brand إلى unit
    _categoryFocusNode = FocusNode();
    _descriptionFocusNode = FocusNode();

  }
  
Future<void> retrieveuserInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
    idwhoseler = prefs1.getInt('idwhoseler') ?? 0;
    // classname = prefs1.getString('marhalahname').toString() ?? "0";
    // subjectname = prefs1.getString('subjectName').toString() ?? "0";
    // form_name = prefs1.getString('formname').toString() ?? "0";
  }
  @override
  void dispose() {
    super.dispose();
    _unitFocusNode.dispose(); // تغيير من brand إلى unit
    _categoryFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _nameController.dispose();
    _unitController.dispose(); // تغيير من brand إلى unit
    _categoryController.dispose();
    _descriptionController.dispose();
  }

  void _submitForm() async {
    FocusScope.of(context).unfocus();
    final uploadingPictureProvider =
        Provider.of<PicturesProvider>(context, listen: false);
  final useride = WholesalerProvider();
Provider.of<WholesalerProvider>(context, listen: false);
    final isValid = _formKey.currentState!.validate();
    final imageList =
        Provider.of<ImageListProductUpload>(context, listen: false);

    if (imageList.images.isEmpty) {
      MySnackBar().showSnackBar('الرجاء اختيار صورة واحدة على الأقل', context,
          duration: const Duration(seconds: 2));
    } else if (isValid) {
      setState(() => _isLoading = true);
      List<String> images = [];

      await uploadingPictureProvider
          .uploadPictures(
              lengthOfImages: imageList.images.length,
              picturesList: imageList.images,
              productsName: _nameController.text.toString())
          .then((img) {
        images.addAll(img);
      });

      // إنشاء نموذج المنتج مع الحقول المطلوبة فقط
      ProductModel productModel = ProductModel(
  idPro: int.parse(const Uuid().v4().substring(0, 8), radix: 16),
  name: _nameController.text.toString(),
  prodImage: images.isNotEmpty ? images.first : '',
  descrption: _descriptionController.text.toString(),
  unite: _unitController.text.toString(),
 
  //idCateg:1014 ,
   idCateg: _getSelectedCategoryId(),
   idWho: idwhoseler,
  //idWho: 2028,
);

      _formKey.currentState!.save();
      final productProvider = Provider.of<ProductsProvider>(context, listen: false);
      await productProvider.addProduct(productModel,File(productModel.prodImage)).then((_) {
        MySnackBar().showSnackBar('تم الرفع بنجاح', context);
        _formKey.currentState?.reset();
        imageList.clear();
        _nameController.clear();
        _unitController.clear();
        _descriptionController.clear();
      }).catchError((error) {
        MyAlertDialog.error(context, error.toString());
      }).whenComplete(() => setState(() => _isLoading = false));
    }
  }

  // دالة للحصول على معرف الفئة المحددة
  int _getSelectedCategoryId() {
    // هنا يجب تنفيذ المنطق للحصول على idCateg من _categories
    // هذا مثال افتراضي، يجب تعديله حسب هيكل بيانات الفئات لديك
    print(_categories[0].idcategories);
    if (_categories.isNotEmpty && _categories[0] is CategoryModel) {
      return _categories.firstWhere(
        (category) => category.name == _categoryController.text,
        orElse: () => _categories[0],
      ).idcategories;
    }
    else{
    return 1; // قيمة افتراضية في حالة عدم العثور

    }
  }

  bool _isFormChanged(BuildContext context) {
    final imageList =
        Provider.of<ImageListProductUpload>(context, listen: false).images;

    return imageList.isNotEmpty ||
        _nameController.text.isNotEmpty ||
        _unitController.text.isNotEmpty ||
        _descriptionController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, void result) async {
        if (didPop) return;
        final bool hasChanges = _isFormChanged(context);

        if (hasChanges) {
          final bool shouldPop =
              await MyAlertDialog.showDiscardDialog(context) ?? false;
          if (context.mounted && shouldPop) {
            Navigator.pop(context);
          }
        } else {
          Navigator.pop(context);
        }
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text("إضافة منتج جديد"),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Consumer<ImageListProductUpload>(
                          builder: (context, imageList, child) {
                            return ReorderableGridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                              ),
                              shrinkWrap: true,
                              itemCount: imageList.images.isEmpty
                                  ? 1
                                  : imageList.images.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  return Center(
                                    key: const ValueKey('add_image'),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          const ImagePreview(
                                            imagePath: '',
                                            height: 50,
                                            width: 50,
                                          ),
                                          Center(
                                            child: InkWell(
                                              onTap: () async {
                                                final pickedImagePath =
                                                    await MyAlertDialog
                                                        .imagePicker(context);

                                                if (pickedImagePath != null) {
                                            // final    pickedImagePath1=  'images\\$pickedImagePath';
                                                  if (pickedImagePath
                                                      is List<String>) {
                                                    imageList.addAll(
                                                        pickedImagePath);
                                                  } else 
                                                  
                                                  if (pickedImagePath
                                                      is String) {
                                                    imageList
                                                        .add(pickedImagePath);
                                                  }
                                                  MySnackBar().showSnackBar(
                                                    'تمت إضافة صورة جديدة',
                                                    context,
                                                    duration: const Duration(
                                                        milliseconds: 300),
                                                  );
                                                }
                                              },
                                              child: const Icon(
                                                Icons.add_circle,
                                                size: 30,
                                                color: Colors.black45,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                } else {
                                  final imageIndex = index - 1;
                                  return Padding(
                                    key: ValueKey(imageList.images[imageIndex]),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5),
                                    child: Container(
                                      decoration: imageIndex == 0
                                          ? BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.black,
                                                  width: 4),
                                            )
                                          : null,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              imageList
                                                  .setThumbnail(imageIndex);
                                            },
                                            child: ImagePreview(
                                              imagePath:
                                                  imageList.images[imageIndex],
                                              height: 190,
                                              width: 190,
                                            ),
                                          ),
                                          Positioned(
                                            top: 15,
                                            right: 5,
                                            child: InkWell(
                                              onTap: () {
                                                imageList.remove(imageIndex);
                                              },
                                              child: Container(
                                                height: 25,
                                                width: 25,
                                                decoration: BoxDecoration(
                                                  color: Colors.black45,
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                ),
                                                child: const Center(
                                                  child: Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                              },
                              onReorder: (oldIndex, newIndex) {
                                imageList.reorderImages(
                                    oldIndex - 1, newIndex - 1);
                              },
                            );
                          },
                        ),

                        // Name Section
                        _sectionTitle('الاسم'),
                        CustomTextField(
                          controller: _nameController,
                          maxLines: 4,
                          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                          hintText: '... اضافة اسم المنتج',
                          nextFocusNode: _unitFocusNode,
                          focusNode: _nameFocusNode,
                        ),

                        // Unit Section (بدلاً من Brand)
                        _sectionTitle('الوحدة'),
                        CustomTextField(
                          controller: _unitController,
                          focusNode: _unitFocusNode,
                          textCapitalization: TextCapitalization.words,
                          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                          hintText: '... اضافة وحدة القياس للمنتج',
                          nextFocusNode: _categoryFocusNode,
                        ),
                        // Category section
                       _sectionTitle('الفئة'),
                        DropdownButtonFormField(
                          focusNode: _categoryFocusNode,
                          onTap: () {
                            FocusScope.of(context)
                                .requestFocus(_descriptionFocusNode);
                          },
                          items: _categories
                              .map(
                                (category) => DropdownMenuItem<String>(
                                  value: category.name,
                                  child: Text(category.name),
                                ),
                              )
                              .toList(),
                          onChanged: (String? value) {
                            setState(() {
                              _categoryController.text = value.toString();
                            });
                          },
                          decoration: InputDecoration(
                            enabledBorder:
                                MyBorder.underlineInputBorder(context),
                          ),
                        ),

                        // Description Section
                        _sectionTitle('الوصف'),
                        const SizedBox(height: 10),
                        CustomTextField(
                          controller: _descriptionController,
                          focusNode: _descriptionFocusNode,
                          textCapitalization: TextCapitalization.sentences,
                          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                          hintText: '... اضافة وصف المنتج',
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.multiline,
                          maxLines: 10,
                        ),
                      ],
                    ),
                  ),
                ),
                // Upload Product Button
                SizedBox(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Material(
                    color: Theme.of(context).primaryColor,
                    child: InkWell(
                    onTap: _submitForm,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'رفع',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Icon(
                                    Icons.cloud_upload_outlined,
                                    color: Colors.white,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 14),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}