import 'package:flutter/material.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/ui/widgets/feeds_product.dart';
import 'package:provider/provider.dart';

import '../routes/route_name.dart';

class FeedsScreen extends StatelessWidget {
  const FeedsScreen({super.key});

  Future<void> _refreshProducts(BuildContext context) async {
    await Provider.of<ProductsProvider>(context, listen: false).fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'المنتجات',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
            ),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
        ),
        body: RefreshIndicator(
          onRefresh: () => _refreshProducts(context),
          child: FutureBuilder<List<ProductModel>>(
            future: productsProvider.fetchProducts(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'حدث خطأ. يرجى المحاولة مرة أخرى لاحقًا.',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => _refreshProducts(context),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              }

              if (snapshot.hasData) {
                final products = snapshot.data!;

                if (products.isEmpty) {
                  return const Center(
                    child: Text(
                      'لا توجد منتجات.',
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      // يمكنك إضافة أي فلاتر أو عنوان فوق الشبكة هنا
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                          ),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return Provider.value(
                              value: products[index],
                              child: Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: FeedsProduct(product: products[index]),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }

              // fallback في حال snapshot ليس به بيانات
              return const Center(
                child: Text(
                  'لا توجد منتجات.',
                  style: TextStyle(fontSize: 16),
                ),
              );
            },
          ),
        ),
        // زر إضافة المنتجات
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushNamed(RouteName.uploadProductScreen);
            // Navigator.pushNamed(
            //     context, '/addProduct');
          },
          backgroundColor: Theme.of(context).primaryColor,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
// floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
