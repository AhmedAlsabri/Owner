import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/widgets/products_images_list_on_details_view.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:owner/core/services/prduct_api.dart';

class ProductDetailScreen extends StatelessWidget {
 
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title:
            const Text('Notifications', style: TextStyle(color: Colors.black)),
        actions: const [
          Padding(
              padding: EdgeInsets.only(right: 16), child: Icon(Icons.more_vert))
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            Image.asset(
              'assets/images/1.png',
              height: 250,
            ),
            const SizedBox(height: 32),
            const Text(
              'Push Notifications are currently turned off',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Enabling push notifications allows us to send you info about our new products, sales, events and more!',
              style: TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const Spacer(flex: 3),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // handle notification enabling
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7B61FF),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: const Text(
                  'Enable Notification',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

 
  