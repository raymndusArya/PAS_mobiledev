import 'package:pas_mobiledev/models/makanan_models.dart';

class CartItemModel {
  final MakananModel makanan;
  final int jumlah;

  const CartItemModel({required this.makanan, this.jumlah = 1});

  int get hargaSatuan => makanan.hargaBayar;

  int get subtotal => hargaSatuan * jumlah;

  CartItemModel copyWith({int? jumlah}) {
    return CartItemModel(makanan: makanan, jumlah: jumlah ?? this.jumlah);
  }
}
