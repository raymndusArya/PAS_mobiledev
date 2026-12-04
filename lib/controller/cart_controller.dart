import 'package:get/get.dart';
import 'package:pas_mobiledev/data/discount_data.dart';
import 'package:pas_mobiledev/models/cart_item_model.dart';
import 'package:pas_mobiledev/models/discount_models.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';
import 'package:pas_mobiledev/models/transaksi_models.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class CartController extends GetxService {
  static const double ppnRate = 0.05;

  final items = <CartItemModel>[].obs;
  final diskonAktif = Rxn<DiskonModel>();

  int get totalItems => items.fold(0, (total, item) => total + item.jumlah);

  /// Jumlah jenis makanan di keranjang (bukan total kuantitas).
  int get itemCount => items.length;

  int get subtotal => items.fold(0, (total, item) => total + item.subtotal);

  int get nilaiDiskon => diskonAktif.value?.hitung(subtotal) ?? 0;

  int get subtotalSetelahDiskon => subtotal - nilaiDiskon;

  double get ppn => subtotalSetelahDiskon * ppnRate;

  double get total => subtotalSetelahDiskon + ppn;

  String? get kodeDiskon => diskonAktif.value?.kode;

  bool get isEmpty => items.isEmpty;

  void addItem(MakananModel makanan, {int jumlah = 1}) {
    if (jumlah < 1) return;

    final index = _indexOf(makanan.namaMakanan);

    if (index == -1) {
      items.add(CartItemModel(makanan: makanan, jumlah: jumlah));
      _validasiDiskon();
      return;
    }

    items[index] = items[index].copyWith(jumlah: items[index].jumlah + jumlah);
    _validasiDiskon();
  }

  void increase(CartItemModel item) => _changeQuantity(item, 1);

  void decrease(CartItemModel item) => _changeQuantity(item, -1);

  void remove(CartItemModel item) {
    items.removeWhere(
      (current) => current.makanan.namaMakanan == item.makanan.namaMakanan,
    );
    _validasiDiskon();
  }

  void clear() {
    items.clear();
    diskonAktif.value = null;
  }

  /// Mengembalikan pesan error, atau `null` jika kode promo berhasil dipakai.
  String? terapkanDiskon(String kode) {
    final diskon = cariDiskon(kode);

    if (diskon == null) return 'Kode promo tidak ditemukan.';
    if (isEmpty) return 'Keranjang masih kosong.';
    if (subtotal < diskon.minBelanja) {
      return 'Minimal belanja ${formatRupiah(diskon.minBelanja)}.';
    }

    diskonAktif.value = diskon;
    return null;
  }

  void hapusDiskon() => diskonAktif.value = null;

  TransaksiModels toTransaksi() {
    return TransaksiModels(
      items: List.unmodifiable(items),
      subtotal: subtotal,
      diskon: nilaiDiskon,
      kodeDiskon: kodeDiskon,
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
      _validasiDiskon();
      return;
    }

    items[index] = items[index].copyWith(jumlah: jumlahBaru);
    _validasiDiskon();
  }

  /// Promo otomatis dilepas jika isi keranjang tidak lagi memenuhi minimal belanja.
  void _validasiDiskon() {
    final diskon = diskonAktif.value;
    if (diskon == null) return;

    if (isEmpty || subtotal < diskon.minBelanja) {
      diskonAktif.value = null;
    }
  }

  int _indexOf(String namaMakanan) {
    return items.indexWhere((item) => item.makanan.namaMakanan == namaMakanan);
  }
}
