import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/transaksi_controller.dart';
import 'package:pas_mobiledev/models/transaksi_models.dart';

class TransaksiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransaksiController>(
      () => TransaksiController(transaksi: Get.arguments as TransaksiModels),
    );
  }
}
