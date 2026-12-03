import 'package:flutter/material.dart';
import 'package:pas_mobiledev/components/custom_button.dart';

class EmptyCartState extends StatelessWidget {
  final VoidCallback onShop;

  const EmptyCartState({super.key, required this.onShop});

  @override
  Widget build(BuildContext context) {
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
            CustomButton(myText: 'Kembali Belanja', onPressed: onShop),
          ],
        ),
      ),
    );
  }
}
