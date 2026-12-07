import 'package:pas_mobiledev/bindings/detail_makanan_binding.dart';
import 'package:pas_mobiledev/bindings/transaksi_binding.dart';
import 'package:pas_mobiledev/pages/cart_page.dart';
import 'package:pas_mobiledev/pages/login_page.dart';
import 'package:pas_mobiledev/pages/main_menu_page.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/pages/detail_makanan_page.dart';
import 'package:pas_mobiledev/pages/list_makanan_page.dart';
import 'package:pas_mobiledev/pages/splash_page.dart';
import 'package:pas_mobiledev/pages/transaksi_page.dart';

class Routes {
  static const splashPage = "/splash";
  static const loginPage = "/login";
  static const mainMenuPage = "/mainmenu";
  static const detailMakanan = "/detailMakanan";
  static const listMakanan = "/listMakanan";
  static const cartPage = "/cart";
  static const transaksiPage = "/transaksiPage";

  static final myPages = [
    GetPage(name: splashPage, page: () => SplashPage()),
    GetPage(name: loginPage, page: () => LoginPage()),
    GetPage(name: mainMenuPage, page: () => MainMenuPage()),
    GetPage(name: cartPage, page: () => CartPage()),
    GetPage(
      name: detailMakanan,
      page: () => DetailMakananPages(),
      binding: DetailMakananBinding(),
    ),
    GetPage(name: listMakanan, page: () => ListMakananPage()),
    GetPage(
      name: transaksiPage,
      page: () => TransaksiPages(),
      binding: TransaksiBinding(),
    ),
  ];
}
