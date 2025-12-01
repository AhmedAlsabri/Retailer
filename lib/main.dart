import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:retailer/core/models/theme_preferences.dart';
import 'package:retailer/core/repositories/order_provider.dart';
import 'package:retailer/core/repositories/wholesaler_repository.dart';
import 'package:retailer/core/services/category_api.dart';
import 'package:retailer/core/services/order_api.dart';
import 'package:retailer/route/route_constants.dart';
import 'package:retailer/route/router.dart' as router;
import 'package:retailer/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'dart:io';
 class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}
void main() async{
   HttpOverrides.global = MyHttpOverrides();
   WidgetsFlutterBinding.ensureInitialized();
  final isDarkTheme = await ThemePreferences().getTheme();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final ApiService apiService = ApiService();
  //runApp(
  runApp(
    MultiProvider(
      providers: [
    Provider<ApiOrderService>(create: (_) => ApiOrderService()),
        ChangeNotifierProvider(create: (_) => OrdersRepository()),

        ChangeNotifierProvider(create: (_) => WholesalerProvider()),
      ],
      child: MyApp(isDarkTheme: isDarkTheme, apiService: apiService),
    ),
  );
   
}

class MyApp extends StatelessWidget {

  final bool isDarkTheme;
  final ApiService apiService;

  const MyApp({super.key, required this.isDarkTheme, required this.apiService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'سوق المدينة',
      theme: AppTheme.lightTheme(context),
      themeMode: ThemeMode.light,
      onGenerateRoute: router.generateRoute,
      initialRoute: onbordingScreenRoute,
      locale: const Locale('ar', 'AE'), // تحديد اللغة العربية
      supportedLocales: const [
        Locale('en', 'US'), // الإنجليزية
        Locale('ar', 'AE'), // العربية
      ],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    );
  }
}
