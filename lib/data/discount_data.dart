import 'package:pas_mobiledev/models/discount_models.dart';

const daftarDiskon = <DiskonModel>[
  DiskonModel(
    kode: 'HEMAT10',
    deskripsi: 'Diskon 10%, maksimal Rp20.000',
    tipe: TipeDiskon.persen,
    nilai: 10,
    minBelanja: 50000,
    maksDiskon: 20000,
  ),
  DiskonModel(
    kode: 'POTONG5K',
    deskripsi: 'Potongan Rp5.000',
    tipe: TipeDiskon.nominal,
    nilai: 5000,
    minBelanja: 30000,
  ),
];

DiskonModel? cariDiskon(String kode) {
  final kodeBersih = kode.trim().toUpperCase();
  for (final diskon in daftarDiskon) {
    if (diskon.kode == kodeBersih) return diskon;
  }
  return null;
}
