import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/custom_button.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/routes.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class CartPage extends GetView<CartController> {
  const CartPage({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);
  static const Color cardColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Keranjang'),
        centerTitle: true,
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        actions: [
          Obx(
            () => controller.items.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: 'Kosongkan keranjang',
                    onPressed: () {
                      _konfirmasiKosongkan();
                    },
                    icon: const Icon(Icons.delete_sweep_outlined),
                  ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return _emptyState();
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final item = controller.items[index];

                  return Dismissible(
                    key: ValueKey(item.makanan.namaMakanan),
                    direction: DismissDirection.endToStart,
                    background: _dismissBackground(),
                    confirmDismiss: (_) => _konfirmasiHapus(item),
                    onDismissed: (_) => controller.remove(item),
                    child: _itemTile(item),
                  );
                },
              ),
            ),
            _summary(),
          ],
        );
      }),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: Colors.white38,
            ),
            const SizedBox(height: 16),
            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tambahkan makanan favoritmu terlebih dahulu.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            CustomButton(
              myText: 'Kembali Belanja',
              onPressed: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemTile(CartItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.makanan.gambar,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 72,
                height: 72,
                color: Colors.white10,
                child: const Icon(Icons.restaurant, color: Colors.white54),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.makanan.namaMakanan,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        final hapus = await _konfirmasiHapus(item);
                        if (hapus) {
                          controller.remove(item);
                        }
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  formatRupiah(item.hargaSatuan),
                  style: const TextStyle(color: Colors.white54),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _quantityButton(
                      Icons.remove,
                      () => controller.decrease(item),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '${item.jumlah}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _quantityButton(Icons.add, () => controller.increase(item)),
                    const Spacer(),
                    Text(
                      formatRupiah(item.subtotal),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.white10,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget _dismissBackground() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: Colors.red.shade700,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.delete_outline, color: Colors.white),
    );
  }

  Widget _summary() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF232323),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _summaryRow('Subtotal', formatRupiah(controller.subtotal)),
            const SizedBox(height: 8),
            _summaryRow('PPN (5%)', formatRupiah(controller.ppn)),
            const Divider(color: Colors.white24, height: 24),
            _summaryRow('Total', formatRupiah(controller.total), isTotal: true),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                myText: 'Checkout',
                onPressed: () {
                  Get.toNamed(
                    Routes.transaksiPage,
                    arguments: controller.toTransaksi(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    final style = TextStyle(
      color: isTotal ? Colors.white : Colors.white70,
      fontSize: isTotal ? 18 : 14,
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

  Future<bool> _konfirmasiHapus(CartItemModel item) async {
    final hasil = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: cardColor,
        title: const Text('Hapus item?', style: TextStyle(color: Colors.white)),
        content: Text(
          '${item.makanan.namaMakanan} akan dihapus dari keranjang.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );

    return hasil ?? false;
  }

  Future<void> _konfirmasiKosongkan() async {
    final hasil = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: cardColor,
        title: const Text(
          'Kosongkan keranjang?',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Semua item akan dihapus.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text(
              'Kosongkan',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );

    if (hasil == true) {
      controller.clear();
    }
  }
}
