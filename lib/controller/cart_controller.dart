import 'package:get/get.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';
import 'package:pas_mobiledev/models/transaksi_models.dart';

class CartController extends GetxService {
  static const double ppnRate = 0.05;

  final items = <CartItemModel>[].obs;

  int get totalItems => items.fold(0, (total, item) => total + item.jumlah);

  /// Jumlah jenis makanan di keranjang (bukan total kuantitas).
  int get itemCount => items.length;

  int get subtotal => items.fold(0, (total, item) => total + item.subtotal);

  double get ppn => subtotal * ppnRate;

  double get total => subtotal + ppn;

  bool get isEmpty => items.isEmpty;

  void addItem(MakananModel makanan, {int jumlah = 1}) {
    if (jumlah < 1) return;

    final index = _indexOf(makanan.namaMakanan);

    if (index == -1) {
      items.add(CartItemModel(makanan: makanan, jumlah: jumlah));
      return;
    }

    items[index] = items[index].copyWith(jumlah: items[index].jumlah + jumlah);
  }

  void increase(CartItemModel item) => _changeQuantity(item, 1);

  void decrease(CartItemModel item) => _changeQuantity(item, -1);

  void remove(CartItemModel item) {
    items.removeWhere(
      (current) => current.makanan.namaMakanan == item.makanan.namaMakanan,
    );
  }

  void clear() => items.clear();

  TransaksiModels toTransaksi() {
    return TransaksiModels(
      items: List.unmodifiable(items),
      subtotal: subtotal,
      ppn: ppn,
      total: total,
    );
  }

  void _changeQuantity(CartItemModel item, int delta) {
    final index = _indexOf(item.makanan.namaMakanan);
    if (index == -1) return;

    final jumlahBaru = items[index].jumlah + delta;

    if (jumlahBaru < 1) {
      items.removeAt(index);
      return;
    }

    items[index] = items[index].copyWith(jumlah: jumlahBaru);
  }

  int _indexOf(String namaMakanan) {
    return items.indexWhere((item) => item.makanan.namaMakanan == namaMakanan);
  }
}
