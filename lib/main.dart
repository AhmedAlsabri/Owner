//import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:owner/core/models/theme_preferences.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/core/view_models/orders_provider.dart';
import 'package:owner/core/view_models/picture_provider.dart';
import 'package:owner/core/view_models/product_upload_image_provider.dart';
import 'package:owner/core/repositories/products_provider.dart';
import 'package:owner/core/view_models/search_provider.dart';
import 'package:owner/core/view_models/theme_change_provider.dart';
import 'package:owner/core/view_models/update_image_provider.dart';
import 'package:owner/core/view_models/user_data_provider.dart';
import 'package:owner/ui/constants/theme_data.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/routes/router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'core/services/category_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isDarkTheme = await ThemePreferences().getTheme();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final ApiService apiService = ApiService();
  //runApp(
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WholesalerProvider()),
      ],
      child: MyApp(isDarkTheme: isDarkTheme, apiService: apiService),
    ),
  );
     
    // DevicePreview(
    //   enabled: true,
    //   builder: (context) =>
   // ),
           //  MyApp(isDarkTheme: isDarkTheme, apiService: apiService),

  //);
}

class MyApp extends StatelessWidget {
  final bool isDarkTheme;
  final ApiService apiService;

  const MyApp({super.key, required this.isDarkTheme, required this.apiService});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => ProductsProvider()),
            ChangeNotifierProvider(create: (_) => PicturesProvider()),
            ChangeNotifierProvider(create: (_) => WholesalerProvider()),
            ChangeNotifierProvider(create: (_) => ImageListProductUpload()),
            ChangeNotifierProvider(create: (_) => UpdateImageProvider()),
            ChangeNotifierProvider(create: (_) => UserDataProvider()),
            ChangeNotifierProvider(
                create: (_) => OrdersProvider(apiService)), // تمرير ApiService
            ChangeNotifierProvider(create: (_) => SearchProvider()),
            ChangeNotifierProvider(
                create: (_) => ThemeChangeProvider(isDarkTheme)),
          ],
          child: Consumer<ThemeChangeProvider>(
            builder: (_, themeChangeProvider, __) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'سوق المدينة',
                theme: Styles.getThemeData(themeChangeProvider.isDarkTheme),
                initialRoute: RouteName.mainScreen,
                onGenerateRoute: Routes.generatedRoute,
               // locale: DevicePreview.locale(context),
                supportedLocales: const [
                  Locale('en', 'US'), // الإنجليزية
                  Locale('ar', 'AE'), // العربية
                ],
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                //builder: DevicePreview.appBuilder,
              );
            },
          ),
        );
      },
    );
  }
}
