import 'package:get/get.dart';
import 'package:splash_screen/model/siswa_model.dart';

class SiswaController extends GetxController{

  final RxList<SiswaModel> siswaList = <SiswaModel>[].obs;
  final Rxn<SiswaModel> selectedSiswa = Rxn<SiswaModel>();

  @override
  void onInit() {
    super.onInit();
    siswaList.assignAll(listSiswa);

    print('Jumlah siswa: ${siswaList.length}');

    for (var siswa in siswaList) {
      print(siswa.nama);
    }
  }

  final List<SiswaModel> listSiswa = [
    SiswaModel(nama: "Muhammad Nazrul Abidin", kelas: 11, pp: 'assets/pp1.png', jurusan: 'PPLG'),
    SiswaModel(nama: "Kevin Agusta", kelas: 11, pp: 'assets/pp1.png', jurusan: 'PPLG'),
  ];

  Future<void> onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    siswaList.assignAll(listSiswa);
  }
}