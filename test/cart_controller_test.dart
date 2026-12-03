import 'package:flutter_test/flutter_test.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';

void main() {
  MakananModel makanan(String nama, String harga) {
    return MakananModel(
      namaMakanan: nama,
      harga: harga,
      deskripsi: '',
      gambar: '',
      rating: '',
    );
  }

  group('CartController', () {
    test('menambahkan item baru dan menghitung total', () {
      final cart = CartController();

      cart.addItem(makanan('Nasi Goreng', 'Rp 15.000'), jumlah: 2);

      expect(cart.items, hasLength(1));
      expect(cart.totalItems, 2);
      expect(cart.subtotal, 30000);
      expect(cart.ppn, 1500);
      expect(cart.total, 31500);
    });

    test('itemCount menghitung jenis item, bukan total kuantitas', () {
      final cart = CartController();

      cart.addItem(makanan('Nasi Goreng', 'Rp 15.000'), jumlah: 3);
      cart.addItem(makanan('Mie Ayam', 'Rp 12.000'), jumlah: 2);

      expect(cart.itemCount, 2);
      expect(cart.totalItems, 5);
    });

    test('menggabungkan item dengan nama yang sama', () {
      final cart = CartController();

      cart.addItem(makanan('Nasi Goreng', 'Rp 15.000'));
      cart.addItem(makanan('Nasi Goreng', 'Rp 15.000'), jumlah: 2);

      expect(cart.items, hasLength(1));
      expect(cart.totalItems, 3);
    });

    test('decrease menghapus item ketika jumlah mencapai nol', () {
      final cart = CartController();
      cart.addItem(makanan('Batagor', 'Rp 11.000'));

      cart.decrease(cart.items.first);

      expect(cart.items, isEmpty);
    });

    test('remove menghapus item berdasarkan nama', () {
      final cart = CartController();
      cart.addItem(makanan('Mie Ayam', 'Rp 12.000'));
      cart.addItem(makanan('Rendang', 'Rp 25.000'));

      cart.remove(cart.items.first);

      expect(cart.items, hasLength(1));
      expect(cart.items.first.makanan.namaMakanan, 'Rendang');
    });

    test('clear mengosongkan keranjang', () {
      final cart = CartController();
      cart.addItem(makanan('Sate Ayam', 'Rp 18.000'));

      cart.clear();

      expect(cart.items, isEmpty);
      expect(cart.totalItems, 0);
      expect(cart.subtotal, 0);
    });

    test('toTransaksi membuat snapshot keranjang', () {
      final cart = CartController();
      cart.addItem(makanan('Gado-Gado', 'Rp 13.000'), jumlah: 2);

      final transaksi = cart.toTransaksi();

      expect(transaksi.items, hasLength(1));
      expect(transaksi.subtotal, 26000);
      expect(transaksi.ppn, 1300);
      expect(transaksi.total, 27300);
    });
  });
}
