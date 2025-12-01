import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/view_models/theme_change_provider.dart';
import 'package:owner/core/view_models/user_data_provider.dart';
import 'package:owner/ui/screens/about.dart'; // صفحة حول التطبيق
import 'package:owner/ui/screens/pending_orders_screen.dart';
import 'package:owner/ui/screens/privacy_policy_screen.dart';
import 'package:owner/ui/screens/profile_screen.dart';
import 'package:owner/ui/screens/terms_of_use_screen.dart';
import 'package:owner/ui/screens/update_users_information.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

String namewhoseler = '';
String logoewhoseler = '';
int idwhwhoseler = 0;

class NavBar extends StatelessWidget {
  const NavBar({super.key});
  Future<void> retrieveuserInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
    namewhoseler = prefs1.getString('namewhoseler') ?? '';
    logoewhoseler = prefs1.getString('logoewhoseler') ?? '';
    idwhwhoseler = prefs1.getInt('idwhoseler') ?? 0;

    // subjectname = prefs1.getString('subjectName').toString() ?? "0";
    // form_name = prefs1.getString('formname').toString() ?? "0";
  }

  @override
  Widget build(BuildContext context) {
    retrieveuserInfo();
    final themeChange = Provider.of<ThemeChangeProvider>(context);
    final isDarkMode = themeChange.isDarkTheme;
    final backgroundColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return SafeArea(
      child: Drawer(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              // زر الرجوع
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
                  onPressed: () {
                    Navigator.pop(context); // إغلاق الـ Drawer
                  },
                ),
              ),
              _buildHeader(context),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildListTile(
                      Icons.pending_actions,
                      'الطلبات المعلقة',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PendingOrdersScreen(),
                          ),
                        );
                      },
                    ),
                    _buildListTile(
                      Icons.account_circle_outlined,
                      'ملفي الشخصي',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    _buildListTile(
                      Icons.policy,
                      'سياسات الخصوصية',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PrivacyPolicyScreen(),
                          ),
                        );
                      },
                    ),
                    _buildListTile(
                      Icons.description,
                      'شروط الاستخدام',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TermsOfUseScreen(),
                          ),
                        );
                      },
                    ),
                    _buildListTile(
                      Icons.info_outline,
                      'حول التطبيق',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutScreen(),
                          ),
                        );
                      },
                    ),
                    _buildDarkModeSwitch(themeChange),
                    _buildListTile(Icons.exit_to_app, 'تسجيل الخروج', () {
                      MyAlertDialog.signOut(context);
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
// Widget _buildHeader(BuildContext context) {
//   return Container(
//     padding: const EdgeInsets.all(20),
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//         colors: [Colors.purple.shade700, Colors.deepPurple.shade900],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       ),
//     ),
//     child: FutureBuilder<WholesalerUpdateModel?>(
//       future: Provider.of<WholesalerProvider>(context, listen: false)
//           .fetchWholesalerById(idwhwhoseler), // استخدام الدالة لجلب البيانات من السيرفر
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (!snapshot.hasData || snapshot.data == null) {
//           return const Center(
//             child: Text(
//               'لا تتوفر بيانات للمستخدم',
//               style: TextStyle(color: Colors.white),
//             ),
//           );
//         }

//         final wholesaler = snapshot.data!;
//         return Column(
//           children: [
//             // صورة التاجر (أو شعار التطبيق)
//             CircleAvatar(
//               radius: 40,
//               backgroundImage: CachedNetworkImageProvider(logoewhoseler),
//               backgroundColor: Colors.white,
//             ),
//             const SizedBox(height: 10),
//             // عرض الاسم التجاري أو أي حقل آخر يمكن عرضه
//             Text(
//               wholesaler.fullname, // أو يمكنك استخدام حقل آخر مثل nametrading
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold),
//             ),
//             // عرض العنوان أو رقم الهاتف أو أي بيانات إضافية
//             Text(
//               wholesaler.address,
//               style: TextStyle(
//                 color: Colors.white.withOpacity(0.8),
//                 fontSize: 14,
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.of(context).pushNamed(
//                   RouteName.updateUserInfo,
//                   arguments: wholesaler,
//                 );
//               },
//               icon: const Icon(Icons.edit, size: 18),
//               label: const Text('تعديل الملف الشخصي'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.white.withOpacity(0.2),
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     ),
//   );
// }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade700, Colors.deepPurple.shade900],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: FutureBuilder<List<WholesalerModel>>(
        future: Provider.of<UserDataProvider>(context, listen: false)
            .fetchWholesalers(
                idwhwhoseler), // استخدام الدالة لجلب البيانات من السيرفر

        // StreamBuilder<WholesalerModel>(
        //   stream: Provider.of<UserDataProvider>(context, listen: false)
        //       .fetchUserData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
                child: Text('لا تتوفر بيانات للمستخدم',
                    style: TextStyle(color: Colors.white)));
          }
          print("==================oooooooooo==============");
          print(snapshot.data);

          final List<WholesalerModel> wholesaler = snapshot.data!;

          return Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: CachedNetworkImageProvider(logoewhoseler),
                backgroundColor: Colors.white,
              ),

              const SizedBox(height: 10),

              Text(namewhoseler,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              // إذا كان لديك حقل آخر لعرض معلومات مثل رقم الهاتف أو العنوان يمكنك إضافته هنا
              // Text(wholesaler.address[0],
              //     style: TextStyle(
              //         color: Colors.white.withOpacity(0.8), fontSize: 14)),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {
                  print("7777777777777777777777");
                  print(wholesaler);

                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) =>
                          UpdateWholesalerInformation(wholesaler)));
                  // (RouteName.updateUserInfo, arguments: wholesaler);
                },
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('تعديل الملف الشخصي'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      onTap: onTap,
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }

  Widget _buildDarkModeSwitch(ThemeChangeProvider themeChange) {
    return SwitchListTile(
      title: const Text('الوضع الداكن'),
      secondary: const Icon(Icons.dark_mode, color: Colors.deepPurple),
      value: themeChange.isDarkTheme,
      onChanged: (bool value) {
        themeChange.isDarkTheme = value;
      },
    );
  }
}
