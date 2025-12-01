import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/view_models/user_data_provider.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class MyUsersScreen extends StatelessWidget {
  const MyUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('حول التطبيق')),
        body: Column(
          children: [
            // معلومات التطبيق والمطورين
            _buildAppInfoSection(context),
            
            // قائمة المستخدمين
            // Expanded(
            //   child: _buildUsersList(context),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppInfoSection(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // شعار التطبيق
            Image.asset(
              'assets/bag.jpg', // تأكد من وجود هذا الملف في مجلد assets
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 10),
            
            // اسم التطبيق
            const Text(
              'اسم التطبيق',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 10),
            
            // معلومات المطورين
            const Text(
              'مطور بواسطة:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('فريق المطورين'),
             const SizedBox(height: 10),
            
            // وسائل التواصل
            const Text(
              ' محمد علي الحرازي:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
             const SizedBox(height: 10),
            
            // وسائل التواصل
            const Text(
              'أسامة الشرعبي :',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // وسائل التواصل
            const Text(
              'للتواصل والدعم:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.phone),
                  onPressed: () => _launchWhatsApp('779084860'), // استبدل برقم الهاتف الفعلي
                ),
                IconButton(
                  icon: const Icon(Icons.email),
                  onPressed: () => _launchEmail('support@example.com'), // استبدل بالإيميل الفعلي
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsersList(BuildContext context) {
    return StreamBuilder<List<WholesalerModel>>(
      stream: Provider.of<UserDataProvider>(context).usersStream,
      builder: (context, snapshot) {
        // حالة التحميل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // حالة الخطأ
        if (snapshot.hasError) {
          return const Center(
            child: Text('حدث خطأ. الرجاء المحاولة مرة أخرى لاحقاً.'),
          );
        }

        // حالة وجود بيانات
        if (snapshot.hasData) {
          final wholesalers = snapshot.data!;
          if (wholesalers.isEmpty) {
            return const Center(
              child: Text('لا يوجد مستخدمون.'),
            );
          }
          
          // ترتيب المستخدمين حسب اسم النشاط التجاري
          wholesalers.sort((a, b) => a.nametrading.compareTo(b.nametrading));
          
          return ListView.builder(
            itemCount: wholesalers.length,
            itemBuilder: (context, index) {
              final wholesaler = wholesalers[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    RouteName.userDetailsScreen,
                    arguments: {'user': wholesaler},
                  );
                },
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Hero(
                          tag: wholesaler.logo,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: wholesaler.logo.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: wholesaler.fullLogoUrl,
                                    height: 50,
                                    width: 50,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        height: 40,
                                        width: 40,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  )
                                : Container(
                                    height: 10.h,
                                    width: 30.w,
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.person,
                                      size: 30,
                                      color: Colors.grey,
                                    ),
                                  ),
                          ),
                        ),
                        const Gap(10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('الاسم: ${wholesaler.nametrading}'),
                              GestureDetector(
                                onTap: () => _launchWhatsApp(wholesaler.phone.toString()),
                                child: Text(
                                  'الجوال: ${wholesaler.phone.toString()}',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              Text('العنوان: ${wholesaler.address}'.truncate(45)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
        // حالة عدم وجود بيانات
        return const Center(
          child: Text('لا يوجد مستخدمون.'),
        );
      },
    );
  }

  // دالة لفتح الواتساب
  Future<void> _launchWhatsApp(String phone) async {
    final url = 'https://wa.me/$phone';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // دالة لفتح الإيميل
  Future<void> _launchEmail(String email) async {
    final url = 'mailto:$email';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}

extension on String {
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }
}



// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:owner/core/models/user_model.dart';
// import 'package:owner/core/view_models/user_data_provider.dart';
// import 'package:owner/ui/routes/route_name.dart';
// import 'package:provider/provider.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:sizer/sizer.dart';

// class MyUsersScreen extends StatelessWidget {
//   const MyUsersScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl, // تحديد اتجاه الواجهة من اليمين إلى اليسار
//       child: Scaffold(
//         appBar: AppBar(title: const Text('المستخدمون')),
//         body: StreamBuilder<List<WholesalerModel>>(
//           stream: Provider.of<UserDataProvider>(context).usersStream,
//           builder: (context, snapshot) {
//             // حالة التحميل
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(
//                 child: CircularProgressIndicator(),
//               );
//             }
//             // حالة الخطأ
//             if (snapshot.hasError) {
//               return const Center(
//                 child: Text('حدث خطأ. الرجاء المحاولة مرة أخرى لاحقاً.'),
//               );
//             }
//             // حالة وجود بيانات
//             if (snapshot.hasData) {
//               final wholesalers = snapshot.data!;
//               if (wholesalers.isEmpty) {
//                 return const Center(
//                   child: Text('لا يوجد مستخدمون.'),
//                 );
//               }
//               // ترتيب المستخدمين حسب اسم النشاط التجاري
//               wholesalers.sort((a, b) => a.nametrading.compareTo(b.nametrading));
//               return ListView.builder(
//                 itemCount: wholesalers.length,
//                 itemBuilder: (context, index) {
//                   final wholesaler = wholesalers[index];
//                   return GestureDetector(
//                     onTap: () {
//                       Navigator.of(context).pushNamed(
//                         RouteName.userDetailsScreen,
//                         arguments: {'user': wholesaler},
//                       );
//                     },
//                     child: Card(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           children: [
//                             Hero(
//                               tag: wholesaler.logo,
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(8.0),
//                                 child: wholesaler.logo.isNotEmpty
//                                     ? CachedNetworkImage(
//                                         imageUrl: wholesaler.fullLogoUrl,
//                                         height: 50,
//                                         width: 50,
//                                         fit: BoxFit.cover,
//                                         placeholder: (context, url) =>
//                                             Shimmer.fromColors(
//                                           baseColor: Colors.grey[300]!,
//                                           highlightColor: Colors.grey[100]!,
//                                           child: Container(
//                                             height: 40,
//                                             width: 40,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         errorWidget: (context, url, error) =>
//                                             const Icon(Icons.error),
//                                       )
//                                     : Container(
//                                         height: 10.h,
//                                         width: 30.w,
//                                         color: Colors.grey[300],
//                                         child: const Icon(
//                                           Icons.person,
//                                           size: 30,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                               ),
//                             ),
//                             const Gap(10),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text('الاسم: ${wholesaler.nametrading}'),
//                                   Text('الجوال: ${wholesaler.phone.toString()}'),
//                                   Text('العنوان: ${wholesaler.address}'.truncate(45)),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }

//             // حالة عدم وجود بيانات
//             return const Center(
//               child: Text('لا يوجد مستخدمون.'),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// extension on String {
//   String truncate(int maxLength, {String suffix = '...'}) {
//     if (length <= maxLength) return this;
//     return '${substring(0, maxLength)}$suffix';
//   }
// }
