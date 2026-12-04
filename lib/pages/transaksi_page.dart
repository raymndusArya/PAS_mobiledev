import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/custom_button.dart';
import 'package:pas_mobiledev/components/custom_section.dart';
import 'package:pas_mobiledev/components/order_item_row.dart';
import 'package:pas_mobiledev/components/summary_row.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/controller/transaksi_controller.dart';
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
                        .map((item) => OrderItemRow(item: item))
                        .toList(growable: false),
                  ),
          ),
          CustomSection(
            title: 'Ringkasan Pembayaran',
            child: Column(
              children: [
                SummaryRow(
                  label: 'Subtotal',
                  value: formatRupiah(transaksi.subtotal),
                ),
                if (transaksi.diskon > 0) ...[
                  const SizedBox(height: 8),
                  SummaryRow(
                    label: transaksi.kodeDiskon == null
                        ? 'Diskon'
                        : 'Diskon (${transaksi.kodeDiskon})',
                    value: '-${formatRupiah(transaksi.diskon)}',
                    valueColor: Colors.greenAccent,
                  ),
                ],
                const SizedBox(height: 8),
                SummaryRow(
                  label: 'PPN (5%)',
                  value: formatRupiah(transaksi.ppn),
                ),
                const Divider(color: Colors.white24, height: 24),
                SummaryRow(
                  label: 'Total',
                  value: formatRupiah(transaksi.total),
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
