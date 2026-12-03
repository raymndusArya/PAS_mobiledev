import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/cart_badge_button.dart';
import 'package:pas_mobiledev/components/custom_button.dart';
import 'package:pas_mobiledev/components/custom_section.dart';
import 'package:pas_mobiledev/components/custom_textfield.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/controller/detail_makanan_controller.dart';
import 'package:pas_mobiledev/routes.dart';

class DetailMakananPages extends GetView<DetailMakananController> {
  const DetailMakananPages({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);

  @override
  Widget build(BuildContext context) {
    final makanan = controller.makanan;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Detail Makanan'),
        centerTitle: true,
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        actions: const [CartBadgeButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tempat Gambar
          Container(
            height: 200,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(makanan.gambar),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // buat nampilin detail
          CustomSection(
            title: 'Informasi',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  makanan.namaMakanan,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    Text(
                      makanan.rating,
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Harga di detail
          CustomSection(
            title: 'Harga',
            child: Text(
              makanan.harga,
              style: const TextStyle(
                fontSize: 20,
                color: Color.fromARGB(255, 252, 252, 252),
              ),
            ),
          ),

          // Deskripsi di detail
          CustomSection(
            title: 'Deskripsi',
            child: Text(
              makanan.deskripsi,
              style: const TextStyle(fontSize: 15, color: Colors.white),
            ),
          ),

          CustomTextfield(
            myHint: 'Masukkan Jumlah yang ingin dibeli',
            controller: controller.jumlahController,
            isNumber: true,
          ),

          const SizedBox(height: 30),

          CustomButton(
            myText: 'Tambah ke Keranjang',
            onPressed: _tambahKeKeranjang,
          ),

          const SizedBox(height: 10),

          OutlinedButton(
            onPressed: _beliSekarang,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white38),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Beli Sekarang',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _tambahKeKeranjang() {
    final jumlah = controller.validasiJumlah();
    if (jumlah == null) return;

    Get.find<CartController>().addItem(controller.makanan, jumlah: jumlah);
    controller.resetJumlah();

    Get.snackbar(
      'Berhasil',
      '${controller.makanan.namaMakanan} ditambahkan ke keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: Colors.black,
    );
  }

  void _beliSekarang() {
    final jumlah = controller.validasiJumlah();
    if (jumlah == null) return;

    Get.find<CartController>().addItem(controller.makanan, jumlah: jumlah);
    controller.resetJumlah();

    Get.toNamed(Routes.cartPage);
  }
}
