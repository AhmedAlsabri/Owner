import 'package:flutter/material.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:provider/provider.dart';

import '../../../core/models/product_model.dart';
import '../../widgets/feeds_product.dart';

class ProductScreen extends StatelessWidget {
  final String nameOfCat;
  const ProductScreen({super.key, required this.nameOfCat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          nameOfCat,
          style: TextStyle(
            color: Theme.of(context).primaryColor,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: Provider.of<ProductsProvider>(context).fetchProductsStream,
        builder: (context, snapshot) {
          // حالة التحميل
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // حالة الخطأ
          if (snapshot.hasError) {
            return const Center(
              child: Text('حدث خطأ. من فضلك حاول مرة اخرى لاحقاً. '),
            );
          }

          // حالة البيانات
          if (snapshot.hasData) {
            final products = snapshot.data!
                .where((product) => product.idCateg.toString() == nameOfCat)
                .toList();

            if (products.isEmpty) {
              return const Center(child: Text('لا يوجد منتجات.'));
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: (MediaQuery.of(context).size.width) /
                      (MediaQuery.of(context).size.width + 190),
                  mainAxisSpacing: 8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                 return Provider.value(
  value: products[index],
  child: Center(
    child: FeedsProduct(product: products[index]),
  ),
);

                },
              ),
            );
          }

          // حالة عدم وجود بيانات
          return const Center(child: Text('لم يتم العثور على أي منتج.'));
        },
      ),
    );
  }


}
