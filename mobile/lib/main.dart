import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'controllers/auth_controller.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/api_client.dart';
import 'services/storage_service.dart';
import 'utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Format tanggal & angka Indonesia (tanpa ini tanggal tampil sebagai teks ISO mentah).
  await initializeDateFormatting('id_ID');
  Intl.defaultLocale = 'id_ID';

  // Layanan global: SharedPreferences -> dio -> sesi login.
  final storage = await Get.putAsync(() => StorageService().init(), permanent: true);
  Get.put(ApiClient(storage).init(), permanent: true);
  final auth = Get.put(AuthController(), permanent: true);

  runApp(
    TabunganWishlistApp(
      // Login otomatis: jika sesi tersimpan, langsung ke Home.
      initialRoute: auth.isLoggedIn ? AppRoutes.home : AppRoutes.login,
      darkMode: storage.isDarkMode,
    ),
  );
}

class TabunganWishlistApp extends StatelessWidget {
  const TabunganWishlistApp({super.key, required this.initialRoute, this.darkMode = false});

  final String initialRoute;
  final bool darkMode;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Tabungan Wishlist',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: initialRoute,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    );
  }
}
