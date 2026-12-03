import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/detail_makanan_controller.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';

class DetailMakananBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailMakananController>(
      () => DetailMakananController(makanan: Get.arguments as MakananModel),
    );
  }
}
