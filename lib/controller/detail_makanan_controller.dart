import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';
import 'package:pas_mobiledev/routes.dart';

class DetailMakananController extends GetxController {
  DetailMakananController({required this.makanan});

  final MakananModel makanan;
  final TextEditingController jumlahController = TextEditingController();

  void tambahKeKeranjang() {
    final jumlah = validasiJumlah();
    if (jumlah == null) return;

    Get.find<CartController>().addItem(makanan, jumlah: jumlah);
    resetJumlah();

    Get.snackbar(
      'Berhasil',
      '${makanan.namaMakanan} ditambahkan ke keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: Colors.black,
    );
  }

  void beliSekarang() {
    final jumlah = validasiJumlah();
    if (jumlah == null) return;

    Get.find<CartController>().addItem(makanan, jumlah: jumlah);
    resetJumlah();

    Get.toNamed(Routes.cartPage);
  }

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
