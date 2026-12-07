import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobiledev/models/login_models.dart';
import 'package:pas_mobiledev/utils/session_keys.dart';
import 'package:pas_mobiledev/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  String txtUsername = '';
  String txtPassword = '';

  var isLoading = false.obs;
  var loginModel = Rxn<LoginModels>();

    Future<void> login() async {
      if(txtUsername.trim().isEmpty || txtPassword.isEmpty) {
        Get.snackbar("Error", "Username dan password harus terisi");
        return;
      }
      var berhasil = false;

      try {
        isLoading.value = true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");

        final response = await http
        .post(
          url, body: {
            "username":txtUsername.trim(),
            "password": txtPassword,
          },
        )
        .timeout(Duration(seconds: 15));

        if (response.statusCode != 200) {
          Get.snackbar("Gagal", "Server menolak permintaan (${response.statusCode}).",
          );
        } else {
          loginModel.value = loginModelsFromJson(response.body);

          if (loginModel.value?.status == true && loginModel.value!.token.isNotEmpty) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(SessionKeys.token, loginModel.value!.token);
            await prefs.setString(SessionKeys.username, txtUsername.trim());

            berhasil = true;
          } else {
            Get.snackbar("Gagal", loginModel.value?.message ?? "Login Gagal.");
          }
        }
      } catch (e) {
        Get.snackbar("Gagal", "Tidak bisa terhubung ke server");
      } finally {
        if(!isClosed) isLoading.value = false;
      }

      if(berhasil) {
        Get.offAllNamed(Routes.mainMenuPage);
      }
    }
  
  }

