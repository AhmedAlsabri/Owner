import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:owner/core/models/product_model.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/widgets/feeds_dialog.dart';
import 'package:owner/ui/widgets/my_button.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

class FeedsProduct extends StatelessWidget {
  final ProductModel product;
  const FeedsProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    double productImageSize = MediaQuery.of(context).size.width * 0.45;
    return SizedBox(
      width: productImageSize,
      height: productImageSize + 90,
      child: Material(
        elevation: 0.4,
        color: Theme.of(context).cardColor,
        child: InkWell(
          onTap: () {
            // Navigation code
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة المنتج
              SizedBox(
                height: productImageSize,
                width: productImageSize,
                child: Stack(
                  children: [
                    Container(
                      height: productImageSize,
                      width: productImageSize,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: product.fullImageUrl,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(color: Colors.white),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                    ),
                    // العدادات والخيارات
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            '1',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: MyButton.smallIcon(
                            context: context,
                            icon: Icons.more_vert,
                            color: Theme.of(context).colorScheme.tertiary,
                            onPressed: () async {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) => FeedsDialog(
                                  product: product,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              // النصوص
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      product.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.descrption,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 10.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
  // Widget build(BuildContext context) {
  //   double productImageSize = MediaQuery.of(context).size.width * 0.45;
  //   return SizedBox(
  //     width: productImageSize,
  //     height: productImageSize + 90,
  //     child: Material(
  //       elevation: 0.4,
  //       color: Theme.of(context).cardColor,
  //       child: InkWell(
  //         onTap: () {
  //           // Navigator.of(context).pushNamed(
  //           //   RouteName.productDetailScreen,
  //           //   arguments: {'productId': product.idPro},
  //           // );
  //         },
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             // الجزء الخاص بالصورة (الـ Stack)
  //             SizedBox(
  //               height: productImageSize,
  //               width: productImageSize,
  //               child: Stack(
  //                 children: [
  //                   Container(
  //                     height: productImageSize,
  //                     width: productImageSize,
  //                     decoration: const BoxDecoration(
  //                       color: Colors.white,
  //                     ),
  //                     child: CachedNetworkImage(
  //                       imageUrl: product.fullImageUrl,
  //                       fit: BoxFit.contain,
  //                       placeholder: (context, url) => Shimmer.fromColors(
  //                         baseColor: Colors.grey[300]!,
  //                         highlightColor: Colors.grey[100]!,
  //                         child: Container(
  //                           color: Colors.white,
  //                         ),
  //                       ),
  //                       errorWidget: (context, url, error) =>
  //                           const Icon(Icons.error),
  //                     ),
  //                   ),
  //                   Padding(
  //                     padding: EdgeInsets.only(left: 15.w, top: 9.h),
  //                     child: Container(
  //                       height: 3.5.h,
  //                       width: 7.w,
  //                       decoration: BoxDecoration(
  //                         color: Colors.white,
  //                         borderRadius: BorderRadius.circular(17),
  //                       ),
  //                       child: Center(
  //                         child: Text(
  //                           '1', // Since we now have single image
  //                           style: const TextStyle(
  //                             color: Colors.black,
  //                             fontWeight: FontWeight.bold,
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                   Padding(
  //                     padding: EdgeInsets.only(left: 35.w, top: 2.h),
  //                     child: Container(
  //                       height: 3.5.h,
  //                       width: 7.w,
  //                       decoration: BoxDecoration(
  //                         color: Colors.white,
  //                         borderRadius: BorderRadius.circular(7),
  //                       ),
  //                       child: Center(
  //                         child: MyButton.smallIcon(
  //                           context: context,
  //                           icon: Icons.more_vert,
  //                           color: Theme.of(context).colorScheme.tertiary,
  //                           onPressed: () async {
  //                             showDialog(
  //                               context: context,
  //                               builder: (BuildContext context) => FeedsDialog(
  //                                 product: product,
  //                               ),
  //                             );
  //                           },
  //                         ),
  //                       ),
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //             // الجزء الخاص بالنصوص (الاسم والوحدة) داخل Flexible لمنع الـ overflow
  //             Flexible(
  //               child: Padding(
  //                 padding: const EdgeInsets.all(10.0),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     Text(
  //                       product.name,
  //                       overflow: TextOverflow.ellipsis,
  //                       style: Theme.of(context).textTheme.bodyLarge,
  //                     ),
  //                     const SizedBox(height: 5),
                     
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             Flexible(
  //               child: Padding(
  //                 padding: const EdgeInsets.all(10.0),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [

  //                      Text(
  //                       product.descrption,
  //                       overflow: TextOverflow.ellipsis,
  //                       style: Theme.of(context).textTheme.bodyLarge,
  //                     ),
  //                     const SizedBox(height: 5),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }


