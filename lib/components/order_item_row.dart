import 'package:flutter/material.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class OrderItemRow extends StatelessWidget {
  final CartItemModel item;

  const OrderItemRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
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
}
