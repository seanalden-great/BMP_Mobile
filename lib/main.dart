// import 'package:bmp_mobile/services/language_service.dart';
// import 'package:bmp_mobile/services/sync_service.dart';
// import 'package:bmp_mobile/translations/app_translations.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// // Import kerangka rute (akan dibuat setelah ini)
// import 'routes/app_pages.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Cek apakah user sudah login sebelumnya dengan membaca Token di lokal HP
//   final prefs = await SharedPreferences.getInstance();
//   final String? token = prefs.getString('auth_token');
//   final String initialRoute =
//       (token != null && token.isNotEmpty) ? Routes.MAIN_LAYOUT : Routes.LOGIN;

//   await Get.putAsync(() => SyncService().init());
//   await Get.putAsync(() => LanguageService().init());

//   runApp(BMPErpApp(initialRoute: initialRoute));
// }

// class BMPErpApp extends StatelessWidget {
//   const BMPErpApp({super.key, required this.initialRoute});

//   final String initialRoute;

//   @override
//   Widget build(BuildContext context) {
//     final langService = Get.find<LanguageService>();

//     return GetMaterialApp(
//       title: 'BMP ERP Mobile',
//       debugShowCheckedModeBanner: false,
//       translations: AppTranslations(),
//       locale: langService.currentLocale.value,
//       fallbackLocale: const Locale('id', 'ID'),
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF2563EB), // Tailwind Blue-600
//           primary: const Color(0xFF2563EB),
//           surface: const Color(0xFFF8FAFC),
//         ),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF2563EB),
//           foregroundColor: Colors.white,
//           elevation: 0,
//           centerTitle: true,
//           titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         useMaterial3: true,
//       ),
//       initialRoute: initialRoute, // Jalur yang ditentukan dari hasil cek sesi
//       getPages: AppPages.routes, // Memanggil daftar jalan/rute
//     );
//   }
// }

// import 'package:bmp_mobile/services/language_service.dart';
// import 'package:bmp_mobile/services/sync_service.dart';
// import 'package:bmp_mobile/services/theme_service.dart';
// import 'package:bmp_mobile/translations/app_translations.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'routes/app_pages.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   final prefs = await SharedPreferences.getInstance();
//   final String? token = prefs.getString('auth_token');
//   final String initialRoute =
//       (token != null && token.isNotEmpty) ? Routes.MAIN_LAYOUT : Routes.LOGIN;

//   await Get.putAsync(() => SyncService().init());
//   await Get.putAsync(() => LanguageService().init());
//   await Get.putAsync(() => ThemeService().init());

//   runApp(BMPErpApp(initialRoute: initialRoute));
// }

// class BMPErpApp extends StatelessWidget {
//   const BMPErpApp({super.key, required this.initialRoute});

//   final String initialRoute;

//   @override
//   Widget build(BuildContext context) {
//     final langService = Get.find<LanguageService>();
//     final themeService = Get.find<ThemeService>();

//     return GetMaterialApp(
//       title: 'BMP ERP Mobile',
//       debugShowCheckedModeBanner: false,
//       translations: AppTranslations(),
//       locale: langService.currentLocale.value,
//       fallbackLocale: const Locale('id', 'ID'),
//       themeMode: themeService.themeMode,
//       theme: ThemeData(
//         brightness: Brightness.light,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF2563EB),
//           primary: const Color(0xFF2563EB),
//           surface: const Color(0xFFF8FAFC),
//           brightness: Brightness.light,
//         ),
//         scaffoldBackgroundColor: const Color(0xFFF1F5F9),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF2563EB),
//           foregroundColor: Colors.white,
//           elevation: 0,
//           centerTitle: true,
//           titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         useMaterial3: true,
//       ),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF2563EB),
//           primary: const Color(0xFF3B82F6),
//           surface: const Color(0xFF1E293B),
//           brightness: Brightness.dark,
//         ),
//         scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate-900
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF1E293B), // Slate-800
//           foregroundColor: Colors.white,
//           elevation: 0,
//           centerTitle: true,
//           titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         useMaterial3: true,
//       ),
//       initialRoute: initialRoute,
//       getPages: AppPages.routes,
//     );
//   }
// }

// lib/main.dart
import 'package:bmp_mobile/services/idle_session_service.dart';
import 'package:bmp_mobile/services/language_service.dart';
import 'package:bmp_mobile/services/sync_service.dart';
import 'package:bmp_mobile/services/theme_service.dart';
import 'package:bmp_mobile/translations/app_translations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cek sesi & idle 15 menit SEBELUM initialRoute ditentukan (anti-flash Dashboard)
  final idleService = await Get.putAsync(() => IdleSessionService().init());
  final String initialRoute =
      idleService.hasValidSession ? Routes.MAIN_LAYOUT : Routes.LOGIN;

  await Get.putAsync(() => SyncService().init());
  await Get.putAsync(() => LanguageService().init());
  await Get.putAsync(() => ThemeService().init());

  runApp(BMPErpApp(initialRoute: initialRoute));
}

class BMPErpApp extends StatelessWidget {
  const BMPErpApp({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    final langService = Get.find<LanguageService>();
    final themeService = Get.find<ThemeService>();
    final idleService = Get.find<IdleSessionService>();

    return GetMaterialApp(
      title: 'BMP ERP Mobile',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: langService.currentLocale.value,
      fallbackLocale: const Locale('id', 'ID'),
      themeMode: themeService.themeMode,
      // Tangkap seluruh sentuhan user lintas halaman untuk reset timer idle 15 menit
      builder: (context, child) {
        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => idleService.recordUserActivity(),
          onPointerMove: (_) => idleService.recordUserActivity(),
          child: child ?? const SizedBox.shrink(),
        );
      },
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          primary: const Color(0xFF2563EB),
          surface: const Color(0xFFF8FAFC),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2563EB),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          primary: const Color(0xFF3B82F6),
          surface: const Color(0xFF1E293B),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E293B),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        useMaterial3: true,
      ),
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    );
  }
}
