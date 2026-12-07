import 'package:get/get.dart';
import 'package:pas_mobiledev/routes.dart';
import 'package:pas_mobiledev/utils/session_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  static const durasiSplash = Duration(milliseconds: 1200);

  @override
  void onReady() {
    super.onReady();
    cekSesi();

  }

  Future<void> cekSesi() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SessionKeys.token) ?? '';

    await Future.delayed(durasiSplash);

    if(isClosed) return;

    if(token.isEmpty) {
      Get.offAllNamed(Routes.loginPage);
    } else {
      Get.offAllNamed(Routes.mainMenuPage);
    }
  }
}