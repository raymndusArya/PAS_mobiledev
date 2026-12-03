import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';

class DetailMakananController extends GetxController {
  DetailMakananController({required this.makanan});

  final MakananModel makanan;
  final TextEditingController jumlahController = TextEditingController();

  int? validasiJumlah() {
    final jumlah = int.tryParse(jumlahController.text.trim());

    if (jumlah == null || jumlah < 1) {
      Get.snackbar(
        'Jumlah tidak valid',
        'Masukkan jumlah minimal 1.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black,
      );
      return null;
    }

    return jumlah;
  }

  void resetJumlah() => jumlahController.clear();

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}
