import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/routes.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Obx(() {
      final jumlah = cart.totalItems;

      return IconButton(
        tooltip: 'Keranjang',
        onPressed: () => Get.toNamed(Routes.cartPage),
        icon: Badge.count(
          count: jumlah,
          isLabelVisible: jumlah > 0,
          child: const Icon(Icons.shopping_cart_outlined),
        ),
      );
    });
  }
}
