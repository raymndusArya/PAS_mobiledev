class MakananModel {
  String namaMakanan;
  String harga;
  String deskripsi;
  String gambar;
  String rating;
  final int diskonPersen;

  MakananModel({
    required this.namaMakanan,
    required this.harga,
    required this.deskripsi,
    required this.gambar,
    required this.rating,
    this.diskonPersen = 0,
  });

  int get hargaAsli =>
      int.tryParse(harga.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  int get hargaAngka => hargaAsli;

  bool get hasDiskon => diskonPersen > 0 && diskonPersen <= 100;

  int get hargaBayar {
    if (!hasDiskon) return hargaAsli;
    return (hargaAsli * (100 - diskonPersen) / 100).round();
  }

  int get nominalDiskon => hargaAsli - hargaBayar;
}
