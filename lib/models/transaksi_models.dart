import 'package:pas_mobiledev/models/cart_item_model.dart';

class TransaksiModels {
  final List<CartItemModel> items;
  final int subtotal;
  final int diskon;
  final String? kodeDiskon;
  final double ppn;
  final double total;

  const TransaksiModels({
    this.items = const [],
    required this.subtotal,
    this.diskon = 0,
    this.kodeDiskon,
    required this.ppn,
    required this.total,
  });
}
