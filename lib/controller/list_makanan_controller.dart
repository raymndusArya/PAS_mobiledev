import 'package:get/get.dart';
import 'package:pas_mobiledev/data/makanan_data.dart';
import 'package:pas_mobiledev/models/makanan_models.dart';

class ListMakananController extends GetxController {
  final List<MakananModel> makananList = buatDaftarMakanan().obs;
}
