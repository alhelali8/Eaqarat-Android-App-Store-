import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'Helper/ChangeLanguage/LocalizationServic.dart';
import 'Helper/ResponsiveWrapper.dart';
import 'Helper/ThemeApp.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init('auth');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isSkippedLogin = AuthLocalDataSourceImp().isLoginSkipped();
    final isLogin = AuthLocalDataSourceImp().getUserData() != null;

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // Theme App =============================================================
      theme: ThemeApp(),

      // responsiveWrapper =====================================================
     builder: (context, widget) => responsiveWrapper(context, widget),

      // ======= lang ==========================================================
      translations: LocalizationService(),
      locale: const Locale('ar', 'EG'),
      fallbackLocale: Locale(
        'en',
        'US',
      ),

      // App Routes ============================================================
      initialRoute: isSkippedLogin || isLogin ? Routes.LOGIN : Routes.HOME,
      // initialRoute: Routes.LOGIN,
      getPages: AppPages.routes,
    );
  }
}

// Flutter 3.0.1,
