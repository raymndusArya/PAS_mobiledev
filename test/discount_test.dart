import 'package:flutter_test/flutter_test.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/models/discount_models.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';

void main() {
  MakananModel makanan(String nama, String harga, {int diskon = 0}) {
    return MakananModel(
      namaMakanan: nama,
      harga: harga,
      deskripsi: '',
      gambar: '',
      rating: '',
      diskonPersen: diskon,
    );
  }

  group('MakananModel diskon produk', () {
    test('tanpa diskon memakai harga asli', () {
      final item = makanan('Mie Ayam', 'Rp 12.000');

      expect(item.hasDiskon, isFalse);
      expect(item.hargaBayar, 12000);
      expect(item.nominalDiskon, 0);
    });

    test('diskon 10 persen membulatkan harga bayar', () {
      final item = makanan('Nasi Goreng', 'Rp 15.000', diskon: 10);

      expect(item.hasDiskon, isTrue);
      expect(item.hargaBayar, 13500);
      expect(item.nominalDiskon, 1500);
    });

    test('diskon 15 persen dihitung dari harga asli', () {
      final item = makanan('Rendang', 'Rp 25.000', diskon: 15);

      expect(item.hargaBayar, 21250);
    });
  });

  group('DiskonModel.hitung', () {
    test('persen dengan maksimal diskon', () {
      const diskon = DiskonModel(
        kode: 'HEMAT10',
        deskripsi: '',
        tipe: TipeDiskon.persen,
        nilai: 10,
        minBelanja: 50000,
        maksDiskon: 20000,
      );

      expect(diskon.hitung(70000), 7000);
      expect(diskon.hitung(500000), 20000);
    });

    test('nominal dibatasi subtotal', () {
      const diskon = DiskonModel(
        kode: 'POTONG5K',
        deskripsi: '',
        tipe: TipeDiskon.nominal,
        nilai: 5000,
      );

      expect(diskon.hitung(30000), 5000);
      expect(diskon.hitung(3000), 3000);
    });

    test('minimal belanja tidak terpenuhi menghasilkan nol', () {
      const diskon = DiskonModel(
        kode: 'POTONG5K',
        deskripsi: '',
        tipe: TipeDiskon.nominal,
        nilai: 5000,
        minBelanja: 30000,
      );

      expect(diskon.hitung(29999), 0);
    });
  });

  group('CartController diskon', () {
    test('subtotal memakai harga setelah diskon produk', () {
      final cart = CartController();

      cart.addItem(makanan('Nasi Goreng', 'Rp 15.000', diskon: 10), jumlah: 2);

      expect(cart.subtotal, 27000);
      expect(cart.ppn, 1350);
      expect(cart.total, 28350);
    });

    test('voucher valid mengubah ppn dan total', () {
      final cart = CartController();
      cart.addItem(makanan('Rendang', 'Rp 25.000', diskon: 15), jumlah: 3);

      final pesan = cart.terapkanDiskon('potong5k');

      expect(pesan, isNull);
      expect(cart.kodeDiskon, 'POTONG5K');
      expect(cart.nilaiDiskon, 5000);
      expect(cart.subtotalSetelahDiskon, 58750);
      expect(cart.ppn, 2937.5);
      expect(cart.total, 61687.5);
    });

    test('voucher tidak dikenal ditolak', () {
      final cart = CartController();
      cart.addItem(makanan('Rendang', 'Rp 25.000'), jumlah: 3);

      final pesan = cart.terapkanDiskon('TIDAKADA');

      expect(pesan, 'Kode promo tidak ditemukan.');
      expect(cart.diskonAktif.value, isNull);
    });

    test('voucher ditolak jika minimal belanja belum terpenuhi', () {
      final cart = CartController();
      cart.addItem(makanan('Mie Ayam', 'Rp 12.000'));

      final pesan = cart.terapkanDiskon('POTONG5K');

      expect(pesan, contains('Minimal belanja'));
      expect(cart.diskonAktif.value, isNull);
    });

    test('voucher otomatis dilepas jika subtotal turun', () {
      final cart = CartController();
      cart.addItem(makanan('Rendang', 'Rp 25.000'), jumlah: 3);
      cart.terapkanDiskon('POTONG5K');

      while (cart.items.first.jumlah > 1) {
        cart.decrease(cart.items.first);
      }

      expect(cart.items.first.jumlah, 1);
      expect(cart.subtotal, 25000);
      expect(cart.diskonAktif.value, isNull);
    });

    test('clear menghapus item dan voucher', () {
      final cart = CartController();
      cart.addItem(makanan('Rendang', 'Rp 25.000'), jumlah: 3);
      cart.terapkanDiskon('POTONG5K');

      cart.clear();

      expect(cart.items, isEmpty);
      expect(cart.diskonAktif.value, isNull);
    });

    test('toTransaksi menyimpan snapshot diskon', () {
      final cart = CartController();
      cart.addItem(makanan('Rendang', 'Rp 25.000', diskon: 15), jumlah: 3);
      cart.terapkanDiskon('HEMAT10');

      final transaksi = cart.toTransaksi();
      cart.clear();

      expect(transaksi.subtotal, 63750);
      expect(transaksi.diskon, 6375);
      expect(transaksi.kodeDiskon, 'HEMAT10');
      expect(transaksi.total, 60243.75);
    });
  });
}
