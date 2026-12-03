import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/cart_controller.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';
import 'package:pas_mobiledev/pages/cart_page.dart';

void main() {
  testWidgets('halaman keranjang menampilkan item dan total', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialBinding: BindingsBuilder(() {
          Get.put<CartController>(CartController(), permanent: true);
        }),
        home: const CartPage(),
      ),
    );

    final cart = Get.find<CartController>();
    cart.addItem(
      MakananModel(
        namaMakanan: 'Nasi Goreng',
        harga: 'Rp 15.000',
        deskripsi: 'Nasi goreng dengan telur.',
        gambar: 'lib/assets/nasiGoreng.jpg',
        rating: '4.5',
      ),
      jumlah: 2,
    );

    await tester.pump();

    expect(find.text('Nasi Goreng'), findsOneWidget);
    expect(find.text('Rp 30.000'), findsNWidgets(2));
    expect(find.text('Rp 31.500'), findsOneWidget);
  });
}
