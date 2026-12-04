enum TipeDiskon { persen, nominal }

class DiskonModel {
  final String kode;
  final String deskripsi;
  final TipeDiskon tipe;
  final double nilai; // 10 = 10%, atau 5000 = Rp5.000
  final int minBelanja;
  final int? maksDiskon; // khusus persen

  const DiskonModel({
    required this.kode,
    required this.deskripsi,
    required this.tipe,
    required this.nilai,
    this.minBelanja = 0,
    this.maksDiskon,
  });

  int hitung(int subtotal) {
    if (subtotal < minBelanja) return 0;

    double hasil = tipe == TipeDiskon.persen ? subtotal * (nilai / 100) : nilai;

    if (maksDiskon != null) {
      hasil = hasil.clamp(0, maksDiskon!.toDouble());
    }

    return hasil.clamp(0, subtotal.toDouble()).round();
  }
}
