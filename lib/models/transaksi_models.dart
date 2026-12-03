import 'package:pas_mobiledev/models/cart_item_model.dart';

class TransaksiModels {
  final List<CartItemModel> items;
  final int subtotal;
  final double ppn;
  final double total;

  const TransaksiModels({
    this.items = const [],
    required this.subtotal,
    required this.ppn,
    required this.total,
  });
}
