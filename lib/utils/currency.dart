import 'package:intl/intl.dart';

final NumberFormat _angka = NumberFormat.decimalPattern('id_ID');

String formatRupiah(num nilai) => 'Rp ${_angka.format(nilai.round())}';
