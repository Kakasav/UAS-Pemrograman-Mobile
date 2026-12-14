import 'package:get/get.dart';

import '../controllers/wishlist_controller.dart';
import '../views/feature_placeholder_page.dart';
import '../views/home_page.dart';
import '../views/login_page.dart';
import '../views/register_page.dart';
import '../views/wishlist_detail_page.dart';
import '../views/wishlist_form_page.dart';
import 'app_routes.dart';

/// Daftar halaman & binding controller.
class AppPages {
  AppPages._();

  static final routes = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.login, page: () => const LoginPage()),
    GetPage(name: AppRoutes.register, page: () => const RegisterPage()),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      // WishlistController hidup selama halaman Home ada, dan dibuang saat logout.
      binding: BindingsBuilder(() => Get.lazyPut(() => WishlistController())),
    ),
    GetPage(name: AppRoutes.wishlistForm, page: () => const WishlistFormPage()),
    GetPage(name: AppRoutes.wishlistDetail, page: () => const WishlistDetailPage()),

    // ---- Halaman milik Orang 2: ganti FeaturePlaceholderPage dengan halaman aslinya ----
    GetPage(
      name: AppRoutes.scan,
      page: () => const FeaturePlaceholderPage(
        title: 'Scan Google ML Kit',
        description: 'Scan label harga untuk membuat wishlist, atau scan struk transfer '
            'untuk mencatat setoran. Hasil scan dikirim lewat WishlistController '
            '(createWishlistFromScan / addSavingFromScan).',
      ),
    ),
    GetPage(
      name: AppRoutes.notes,
      page: () => const FeaturePlaceholderPage(
        title: 'Catatan Lokal',
        description: 'Catatan pribadi yang disimpan di database lokal (SQLite).',
      ),
    ),
    GetPage(
      name: AppRoutes.reminders,
      page: () => const FeaturePlaceholderPage(
        title: 'Pengingat Menabung',
        description: 'Jadwal notifikasi pengingat setoran rutin.',
      ),
    ),
  ];
}
