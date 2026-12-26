import 'package:get/get.dart';
import 'package:splash_screen/model/siswa_model.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class SiswaController extends GetxController{

  final RxList<SiswaModel> siswaList = <SiswaModel>[].obs;
  final Rxn<SiswaModel> selectedSiswa = Rxn<SiswaModel>();
  final ImagePicker picker = ImagePicker();
  final Rxn<File> selectedImage = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
    siswaList.assignAll(listSiswa);
  }

  Future<void> pilihFoto() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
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