import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CartController>(CartController(), permanent: true);
  }
}
