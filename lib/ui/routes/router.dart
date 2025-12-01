import 'package:flutter/material.dart';
import 'package:owner/core/models/product_model.dart' as product; // Add prefix
import 'package:owner/core/models/user_model.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/screens/about.dart';
import 'package:owner/ui/screens/bottom_bar.dart';
import 'package:owner/ui/screens/feeds.dart';
import 'package:owner/ui/screens/home.dart';
import 'package:owner/ui/screens/inner_screens/forgot_password.dart';
import 'package:owner/ui/screens/inner_screens/product_detail.dart';
import 'package:owner/ui/screens/inner_screens/product_screen.dart';
import 'package:owner/ui/screens/inner_screens/users_location.dart';
import 'package:owner/ui/screens/log_in.dart';
import 'package:owner/ui/screens/main_screen.dart';
import 'package:owner/ui/screens/orders_list.dart';
import 'package:owner/ui/screens/pending_orders_screen.dart'; // صفحة الطلبات المعلقة
import 'package:owner/ui/screens/privacy_policy_screen.dart'; // صفحة سياسات الخصوصية
import 'package:owner/ui/screens/profile_screen.dart'; // صفحة ملفي الشخصي
import 'package:owner/ui/screens/search.dart';
import 'package:owner/ui/screens/sign_up.dart';
import 'package:owner/ui/screens/terms_of_use_screen.dart'; // صفحة شروط الاستخدام
import 'package:owner/ui/screens/update_product.dart';
import 'package:owner/ui/screens/upload_product.dart';
import 'package:owner/ui/screens/user_details.dart';

import '../screens/conversations_screen.dart';
import '../screens/wholesaler_chat_screen.dart';

class Routes {
  static Route<dynamic> generatedRoute(RouteSettings settings) {
    switch (settings.name) {
      // الحالات الحالية
      case RouteName.mainScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MainScreen());

      case RouteName.homeScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const HomeScreen());

      case RouteName.bottomBarScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const BottomBarScreen());
      case RouteName.logInScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const LogInScreen());
      case RouteName.searchScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SearchScreen());
      case RouteName.signUpScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SignUpScreen());
      case RouteName.forgotPasswordScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const ForgotPasswordScreen());
      case RouteName.productDetailScreen:
        Map<String, Object>? args = settings.arguments as Map<String, Object>;
        // int productId = args['productId'] as int;
        return MaterialPageRoute(
            builder: (BuildContext context) => ProductDetailScreen(
                // productId: productId,
                ));
      // case chatScreenRoute:
      //   return MaterialPageRoute(
      //     builder: (context) => const ChatScreen(
      //       chatId: '', senderName: '', receiverName: '', receiverImageUrl: '',
      //       senderImageUrl: '',
      //       // chatId: '1',
      //       // senderName: 'ياسر',
      //       // receiverName: 'الحرازي',
      //       // receiverImageUrl: 'assets/images/cargo.png',
      //       // senderImageUrl: 'assets/images/cargo.png',
      //     ),
      //   );
      case RouteName.wholesalerChatScreenRoute:
        return MaterialPageRoute(
          builder: (BuildContext context) => const ConversationsScreen(),
        );
      case RouteName.wholesalerChatScreenRoute:
        return MaterialPageRoute(
          builder: (BuildContext Context) => const WholesalerChatScreen(
            chatId: '',
            senderName: '',
            receiverName: '',
            receiverImageUrl: '',
            senderImageUrl: '',
          ),
        );

      case RouteName.updateProductScreen:
        print("productModel");

        Map<String, Object>? args = settings.arguments as Map<String, Object>;

        product.ProductModel productModel =
            args['product'] as product.ProductModel;

        // Use the prefix
        return MaterialPageRoute(
          builder: (BuildContext context) => UpdateProductScreen(
            products: productModel,
          ),
        );

      case RouteName.feedsScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const FeedsScreen());
      case RouteName.categoryScreen:
        final args = settings.arguments as Map<String,
            dynamic>?; // استخدم dynamic لأن القيمة قد لا تكون String
        final String cat =
            args?['cat']?.toString() ?? 'افتراضي'; // اجعل القيمة آمنة
        return MaterialPageRoute(
          builder: (BuildContext context) => ProductScreen(
            nameOfCat: cat,
          ),
        );
      case RouteName.uploadProductScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const UploadProductScreen());
      case RouteName.ordersListScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const OrdersList());

      case RouteName.userDetailsScreen:
        final Map<String, dynamic> args =
            settings.arguments as Map<String, dynamic>;
        final WholesalerModel wholesaler =
            args['wholesaler'] as WholesalerModel;
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              WholesalerDetails(wholesaler: wholesaler),
        );

      case RouteName.usersLocation:
        Map<String, dynamic>? args = settings.arguments as Map<String, dynamic>;
        double lat = args['lat'] as double;
        double lon = args['lon'] as double;
        String name = args['name'] as String;
        return MaterialPageRoute(
            builder: (BuildContext context) => UsersLocations(
                  latitude: lat,
                  longitude: lon,
                  name: name,
                ));

      // case RouteName.updateUserInfo:
      // final WholesalerModel wholesaler = settings.arguments as WholesalerModel;
      // return MaterialPageRoute(
      //   builder: (BuildContext context) => UpdateWholesalerInformation(wholesaler: wholesaler),
      // );
      // الحالات الجديدة
      case RouteName.pendingOrders:
        return MaterialPageRoute(
            builder: (BuildContext context) => const PendingOrdersScreen());

      case RouteName.profile:
        return MaterialPageRoute(
            builder: (BuildContext context) => const ProfileScreen());

      case RouteName.privacyPolicy:
        return MaterialPageRoute(
            builder: (BuildContext context) => const PrivacyPolicyScreen());

      case RouteName.termsOfUse:
        return MaterialPageRoute(
            builder: (BuildContext context) => const TermsOfUseScreen());

      case RouteName.aboutScreen:
        return MaterialPageRoute(
            builder: (BuildContext context) => const AboutScreen());

      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text("No route defined"),
            ),
          );
        });
    }
  }
}
