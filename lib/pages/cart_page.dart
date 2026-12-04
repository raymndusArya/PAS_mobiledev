import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/cart_item_tile.dart';
import 'package:pas_mobiledev/components/cart_summary_panel.dart';
import 'package:pas_mobiledev/components/empty_cart_state.dart';
import 'package:pas_mobiledev/components/promo_code_field.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/routes.dart';
import 'package:pas_mobiledev/utils/confirm_dialog.dart';

class CartPage extends GetView<CartController> {
  const CartPage({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Keranjang'),
        centerTitle: true,
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        actions: [
          Obx(
            () => controller.items.isEmpty
                ? SizedBox.shrink()
                : IconButton(
                    tooltip: 'Kosongkan keranjang',
                    onPressed: () {
                      kosongkanKeranjang();
                    },
                    icon: const Icon(Icons.delete_sweep_outlined),
                  ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return EmptyCartState(onShop: () => Get.back());
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final item = controller.items[index];

                  return CartItemTile(
                    item: item,
                    onIncrease: () => controller.increase(item),
                    onDecrease: () => controller.decrease(item),
                    onDelete: () => controller.remove(item),
                  );
                },
              ),
            ),
            PromoCodeField(
              kodeAktif: controller.kodeDiskon,
              deskripsiAktif: controller.diskonAktif.value?.deskripsi,
              onApply: terapkanPromo,
              onRemove: controller.hapusDiskon,
            ),
            CartSummaryPanel(
              subtotal: controller.subtotal,
              diskon: controller.nilaiDiskon,
              kodeDiskon: controller.kodeDiskon,
              ppn: controller.ppn,
              total: controller.total,
              onCheckout: checkout,
            ),
          ],
        );
      }),
    );
  }

  Future<void> kosongkanKeranjang() async {
    final kosongkan = await showConfirmDialog(
      title: 'Kosongkan keranjang?',
      message: 'Semua item akan dihapus.',
      confirmLabel: 'Kosongkan',
    );

    if (kosongkan) {
      controller.clear();
    }
  }

  String? terapkanPromo(String kode) {
    final pesan = controller.terapkanDiskon(kode);

    if (pesan == null) {
      Get.snackbar(
        'Promo diterapkan',
        'Kode ${kode.trim().toUpperCase()} berhasil dipakai.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black,
      );
    }

    return pesan;
  }

  void checkout() {
    Get.toNamed(Routes.transaksiPage, arguments: controller.toTransaksi());
  }
}
