class MakananModel {
  String namaMakanan;
  String harga;
  String deskripsi;
  String gambar;
  String rating;

  MakananModel({
    required this.namaMakanan,
    required this.harga,
    required this.deskripsi,
    required this.gambar,
    required this.rating,
  });

  int get hargaAngka =>
      int.tryParse(harga.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
}
