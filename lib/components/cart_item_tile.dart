import 'package:flutter/material.dart';
import 'package:pas_mobiledev/components/cart_item_card.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/utils/confirm_dialog.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onDelete;

  const CartItemTile({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onDelete,
  });

  Future<bool> _konfirmasiHapus() {
    return showConfirmDialog(
      title: 'Hapus item?',
      message: '${item.makanan.namaMakanan} akan dihapus dari keranjang.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.makanan.namaMakanan),
      direction: DismissDirection.endToStart,
      background: const _DismissBackground(),
      confirmDismiss: (_) => _konfirmasiHapus(),
      onDismissed: (_) => onDelete(),
      child: CartItemCard(
        item: item,
        onIncrease: onIncrease,
        onDecrease: onDecrease,
        onDelete: () async {
          if (await _konfirmasiHapus()) {
            onDelete();
          }
        },
      ),
    );
  }
}

class _DismissBackground extends StatelessWidget {
  const _DismissBackground();

  @override
  Widget build(BuildContext context) {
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
}
