import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/custom_button.dart';
import 'package:pas_mobiledev/components/custom_section.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/controller/transaksi_controller.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/routes.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class TransaksiPages extends GetView<TransaksiController> {
  const TransaksiPages({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);

  @override
  Widget build(BuildContext context) {
    final transaksi = controller.transaksi;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Transaksi', style: TextStyle(color: Colors.white)),
        backgroundColor: bgColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CustomSection(
            title: 'Pesanan',
            child: transaksi.items.isEmpty
                ? const Text(
                    'Tidak ada item',
                    style: TextStyle(color: Colors.white70),
                  )
                : Column(
                    children: transaksi.items
                        .map(_itemRow)
                        .toList(growable: false),
                  ),
          ),
          CustomSection(
            title: 'Ringkasan Pembayaran',
            child: Column(
              children: [
                _summaryRow('Subtotal', formatRupiah(transaksi.subtotal)),
                const SizedBox(height: 8),
                _summaryRow('PPN (5%)', formatRupiah(transaksi.ppn)),
                const Divider(color: Colors.white24, height: 24),
                _summaryRow(
                  'Total',
                  formatRupiah(transaksi.total),
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          CustomButton(myText: 'Bayar', onPressed: _bayar),
        ],
      ),
    );
  }

  Widget _itemRow(CartItemModel item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${item.jumlah}x ${item.makanan.namaMakanan}',
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Text(
            formatRupiah(item.subtotal),
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    final style = TextStyle(
      color: isTotal ? Colors.white : Colors.white70,
      fontSize: isTotal ? 18 : 15,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }

  void _bayar() {
    Get.find<CartController>().clear();
    Get.offAllNamed(Routes.mainMenuPage);

    Get.snackbar(
      'Pembayaran berhasil',
      'Terima kasih sudah memesan.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: Colors.black,
    );
  }
}
