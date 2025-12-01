import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/core/view_models/update_image_provider.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:owner/ui/utils/ui_tools/my_snackbar.dart';
import 'package:owner/ui/widgets/image_preview.dart' as placeHolder;
import 'package:provider/provider.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';
import 'package:sizer/sizer.dart';

class UpdateProductScreen extends StatefulWidget {
  final ProductModel? products;
  const UpdateProductScreen({super.key, this.products});

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
    late final TextEditingController _imagController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _unitController;
  late final FocusNode _nameFocusNode;
  late final FocusNode _descriptionFocusNode;
  late final FocusNode _unitFocusNode;
  
  bool _isLoading = false;
  bool _isInitializing = true;
  ProductModel? _initialProduct;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _initializeProductData();
  }

  void _initializeControllers() {
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _unitController = TextEditingController();
    _imagController = TextEditingController();

    _nameFocusNode = FocusNode();
    _descriptionFocusNode = FocusNode();
    _unitFocusNode = FocusNode();
  }

  Future<void> _initializeProductData() async {
    try {
      // محاولة الحصول على بيانات المنتج إما من المُنشئ أو من الـ arguments
      final product = widget.products ?? await _getProductFromArguments();
      
      if (product == null) {
        throw Exception('لم يتم توفير بيانات المنتج');
      }

      _initialProduct = product;
      _imagController.text=product.fullImageUrl;
      _nameController.text = product.name;
      _descriptionController.text = product.descrption;
      _unitController.text = product.unite;

      // تهيئة الصور بعد اكتمال بناء الويدجت
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final imageProvider = Provider.of<UpdateImageProvider>(context, listen: false);
        imageProvider.reset();
        if (product.prodImage.isNotEmpty) {
          imageProvider.add(product.prodImage);
        }
      });
    } catch (e) {
      _errorMessage = 'خطأ في تحميل بيانات المنتج: ${e.toString()}';
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_errorMessage!))
        );
        Navigator.pop(context);
      }
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
      }
    }
  }

  Future<ProductModel?> _getProductFromArguments() async {
    await Future.delayed(const Duration(milliseconds: 50)); // تأخير بسيط لضمان اكتمال بناء الشجرة
    final route = ModalRoute.of(context);
    if (route?.settings.arguments != null) {
      final args = route!.settings.arguments;
      if (args is Map<String, dynamic> && args['product'] != null) {
        return args['product'] as ProductModel;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _unitController.dispose();
    _nameFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _unitFocusNode.dispose();
    super.dispose();
  }

  bool _hasChanges() {
    if (_initialProduct == null) return false;
    
    final imageProvider = Provider.of<UpdateImageProvider>(context, listen: false);
    final currentImage = imageProvider.images.firstOrNull?.urlOfTheImage ?? '';
    
    return _nameController.text != _initialProduct!.name ||
           _descriptionController.text != _initialProduct!.descrption ||
           _unitController.text != _initialProduct!.unite ||
           currentImage != _initialProduct!.prodImage;
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate() || _initialProduct == null) return;
    
    setState(() => _isLoading = true);
    
    try {
      final imageProvider = Provider.of<UpdateImageProvider>(context, listen: false);
      final productsProvider = Provider.of<ProductsProvider>(context, listen: false);
      
      final updatedProduct = ProductModel(
        idPro: _initialProduct!.idPro,
        name: _nameController.text,
        descrption: _descriptionController.text,
        unite: _unitController.text,
        prodImage: imageProvider.images.firstOrNull?.urlOfTheImage ?? '',
        idCateg: _initialProduct!.idCateg,
        idWho: _initialProduct!.idWho,
      );
      
      await productsProvider.updateProduct(updatedProduct,updatedProduct.idPro);
      
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        MySnackBar().showSnackBar(
          'حدث خطأ أثناء التحديث: ${e.toString()}',
          context,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isInitializing) {
      return Scaffold(
        body: Center(
          child: SpinKitFadingCircle(
            itemBuilder: (BuildContext context, int index) {
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: index.isEven ? Colors.white : Colors.green,
                ),
              );
            },
          ),
        ),
      );
    }

    if (_errorMessage != null || _initialProduct == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: Text(_errorMessage ?? 'بيانات المنتج غير متوفرة'),
        ),
      );
    }

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        
        if (_hasChanges()) {
          final shouldPop = await MyAlertDialog.showDiscardDialog(context) ?? false;
          if (shouldPop && mounted) Navigator.pop(context);
        } else {
          if (mounted) Navigator.pop(context);
        }
      },
      child: ModalProgressHUD(
        inAsyncCall: _isLoading,
        progressIndicator: _buildLoadingIndicator(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text("تحديث المنتج"),
            centerTitle: true,
          ),
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildImageSection(),
                    _buildFormFields(),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return SpinKitFadingCircle(
      itemBuilder: (BuildContext context, int index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: index.isEven ? Colors.white : Colors.green,
          ),
        );
      },
    );
  }

  Widget _buildImageSection() {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Consumer<UpdateImageProvider>(
        builder: (context, imageProvider, child) {
          return ReorderableGridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            shrinkWrap: true,
            itemCount: imageProvider.images.isEmpty ? 1 : imageProvider.images.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildAddImageButton(imageProvider);
              } else {
                return _buildImageItem(imageProvider, index - 1);
              }
            },
            onReorder: (oldIndex, newIndex) {
              imageProvider.reorderImages(oldIndex - 1, newIndex - 1);
            },
          );
        },
      ),
    );
  }

  Widget _buildAddImageButton(UpdateImageProvider imageProvider) {
    return Center(
      key: const ValueKey('add_image'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const placeHolder.ImagePreview(
              imagePath: '',
              height: 50,
              width: 50,
            ),
            Center(
              child: InkWell(
                onTap: () async {
                  final imagePath = await MyAlertDialog.imagePicker(context);
                  if (imagePath != null) {
                    if (imagePath is List<String>) {
                      imageProvider.addAll(imagePath);
                    } else if (imagePath is String) {
                      imageProvider.add(imagePath);
                    }
                    MySnackBar().showSnackBar(
                      'تمت إضافة الصورة بنجاح',
                      context,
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
  }

  Widget _buildImageItem(UpdateImageProvider imageProvider, int index) {
    return Padding(
      key: ValueKey(imageProvider.images[index]),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        decoration: index == 0
            ? BoxDecoration(
                border: Border.all(color: Colors.black, width: 4),
              )
            : null,
        child: Stack(
          alignment: Alignment.center,
          children: [
            InkWell(
              onTap: () => imageProvider.setThumbnail(index),
              child: ImagePreview(
                imagePath: imageProvider.images[index].urlOfTheImage,
                height: 190,
                width: 190,
              ),
            ),
            Positioned(
              top: 15,
              right: 5,
              child: InkWell(
                onTap: () => imageProvider.remove(index),
                child: Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(20),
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

  Widget _buildFormFields() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextFieldSection(
            title: 'الاسم',
            controller: _nameController,
            focusNode: _nameFocusNode,
            hintText: '... إضافة اسم المنتج',
            validator: (value) => value!.isEmpty ? 'مطلوب' : null,
            nextFocusNode: _descriptionFocusNode,
          ),
          _buildTextFieldSection(
            title: 'الوحدة',
            controller: _unitController,
            focusNode: _unitFocusNode,
            hintText: '... إضافة وحدة القياس',
            validator: (value) => value!.isEmpty ? 'مطلوب' : null,
          ),
          _buildTextFieldSection(
            title: 'الوصف',
            controller: _descriptionController,
            focusNode: _descriptionFocusNode,
            hintText: '... إضافة وصف المنتج',
            validator: (value) => value!.isEmpty ? 'مطلوب' : null,
            maxLines: 5,
            isDescription: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldSection({
    required String title,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required String? Function(String?) validator,
    FocusNode? nextFocusNode,
    int maxLines = 1,
    bool isDescription = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[600]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey[400]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey[400]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          validator: validator,
          textInputAction: isDescription ? TextInputAction.done : TextInputAction.next,
          keyboardType: isDescription ? TextInputType.multiline : TextInputType.text,
          onFieldSubmitted: (_) {
            if (nextFocusNode != null) {
              FocusScope.of(context).requestFocus(nextFocusNode);
            }
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildButton(
            text: 'الغاء',
            icon: Icons.close,
            onPressed: () => Navigator.pop(context),
          ),
          _buildButton(
            text: 'حفظ',
            icon: Icons.save,
            onPressed: _saveChanges,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
        ),
      ),
    );
  }
}

class ImagePreview extends StatelessWidget {
  final String imagePath;
  final double height;
  final double width;

  const ImagePreview({
    super.key,
    required this.imagePath,
    this.height = 100,
    this.width = 100,
  });

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = imagePath.startsWith('http');
    
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
        image: DecorationImage(
          image: isNetworkImage
              ? CachedNetworkImageProvider(imagePath)
              : FileImage(File(imagePath)) as ImageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}