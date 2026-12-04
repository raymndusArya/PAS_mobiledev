import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/components/cart_badge_button.dart';
import 'package:pas_mobiledev/components/custom_section.dart';
import 'package:pas_mobiledev/components/custom_textfield.dart';
import 'package:pas_mobiledev/controller/detail_makanan_controller.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class DetailMakananPages extends GetView<DetailMakananController> {
  const DetailMakananPages({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);

  @override
  Widget build(BuildContext context) {
    final makanan = controller.makanan;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Detail Makanan'),
        centerTitle: true,
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        actions: [CartBadgeButton()],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Tempat Gambar
          Container(
            height: 200,
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(makanan.gambar),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // buat nampilin detail
          CustomSection(
            title: 'Informasi',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  makanan.namaMakanan,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber),
                    Text(
                      makanan.rating,
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Harga di detail
          CustomSection(
            title: 'Harga',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      formatRupiah(makanan.hargaBayar),
                      style: TextStyle(
                        fontSize: 20,
                        color: Color.fromARGB(255, 252, 252, 252),
                      ),
                    ),
                    if (makanan.hasDiskon) ...[
                      SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '-${makanan.diskonPersen}%',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (makanan.hasDiskon)
                  Text(
                    formatRupiah(makanan.hargaAsli),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white38,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
              ],
            ),
          ),

          // Deskripsi di detail
          CustomSection(
            title: 'Deskripsi',
            child: Text(
              makanan.deskripsi,
              style: TextStyle(fontSize: 15, color: Colors.white),
            ),
          ),

          CustomTextfield(
            myHint: 'Masukkan Jumlah yang ingin dibeli',
            controller: controller.jumlahController,
            isNumber: true,
          ),

          SizedBox(height: 30),

          Row(
            children: [
              Tooltip(
                message: 'Tambah ke Keranjang',
                child: OutlinedButton(
                  onPressed: controller.tambahKeKeranjang,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.white38),
                    minimumSize: Size(64, 52),
                    padding: EdgeInsets.zero,
                    shape: StadiumBorder(),
                  ),
                  child: Icon(Icons.add_shopping_cart),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: controller.beliSekarang,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 13, 150, 255),
                    foregroundColor: Colors.white,
                    minimumSize: Size.fromHeight(52),
                    shape: StadiumBorder(),
                    textStyle: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  child: Text('Beli Sekarang'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
