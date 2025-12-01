import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/ui/constants/app_constants.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/widgets/my_button.dart';
import 'package:provider/provider.dart';
import '../../core/models/product_model.dart';

class FeedsDialog extends StatefulWidget {
  final ProductModel product;
  const FeedsDialog({super.key, required this.product});

  @override
  State<FeedsDialog> createState() => _FeedsDialogState();
}

class _FeedsDialogState extends State<FeedsDialog> {
  bool loadingOnDeletion = false;
  bool loadingOnEdit = false;

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context, listen: false);

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      child: SingleChildScrollView(
        child: (loadingOnDeletion || loadingOnEdit)
            ? Center(
                child: SpinKitFadingCircle(
                  itemBuilder: (BuildContext context, int index) {
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        color: index.isEven ? Colors.white : Colors.green,
                      ),
                    );
                  },
                ),
              )
            : SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Column(
                  children: [
                    // صورة المنتج
                    _buildProductImage(),
                    // أزرار الحذف والتعديل
                    _buildActionButtons(productsProvider),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Stack(
      children: [
        Container(
          height: MediaQuery.of(context).size.width * 0.6,
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: NetworkImage(widget.product.fullImageUrl),
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          right: 2,
          child: MyButton.smallIcon(
            context: context,
            icon: mCloseIcon,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ProductsProvider productsProvider) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Row(
        children: [
          const SizedBox(width: 5),
          // زر الحذف
          _buildDeleteButton(productsProvider),
          const SizedBox(width: 5),
          const VerticalDivider(width: 1, thickness: 1),
          const SizedBox(width: 5),
          // زر التعديل
          _buildEditButton(),
          const SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _buildDeleteButton(ProductsProvider productsProvider) {
    return Expanded(
      flex: 1,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(7),
        ),
        child: InkWell(
          onTap: () => _handleDelete(productsProvider),
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Delete", style: TextStyle(color: Colors.white)),
                SizedBox(width: 20),
                Icon(Icons.delete, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEditButton() {
    return Expanded(
      flex: 1,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(7),
        ),
        child: InkWell(
          onTap: () => _handleEdit(),
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Edit", style: TextStyle(color: Colors.white)),
                SizedBox(width: 20),
                Icon(Icons.edit_note_sharp, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleDelete(ProductsProvider productsProvider) async {
    setState(() => loadingOnDeletion = true);
    
    try {
      await productsProvider.deleteProduct(id: widget.product.idPro);
      
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => loadingOnDeletion = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting product: ${e.toString()}'))
        );
        
      }
    }
  }

  Future<void> _handleEdit() async {
    setState(() => loadingOnEdit = true);
    
    try {
      
      // تأخير التنقل قليلاً لضمان رؤية مؤشر التحميل
     // await Future.delayed(const Duration(milliseconds: 100));
      
      if (mounted) {

        await Navigator.of(context).pushNamed(
          RouteName.updateProductScreen,
          
          arguments: {'product': widget.product},
        );
                    
  
               
        // إغلاق الديالوج بعد العودة من صفحة التعديل
        if (mounted) Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => loadingOnEdit = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error navigating to edit: ${e.toString()}'))
        );
      }
    } finally {
      if (mounted) {
        setState(() => loadingOnEdit = false);
      }
    }
  }
}