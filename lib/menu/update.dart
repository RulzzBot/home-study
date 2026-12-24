
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:splash_screen/controller/siswa_controller.dart';

class Update extends StatelessWidget {
  const Update({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SiswaController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Update Siswa'),
      ),
      body: Obx(() {
        final siswa = controller.selectedSiswa.value;

        if (siswa == null) {
          return Center(
            child: Text('Pilih sisswa terlebih dahulu'),
          );
        }

        return Column(
          children: [
            Text(siswa.nama),
            Text(siswa.kelas.toString()),
            Text(siswa.jurusan),
          ],
        );
      }),
    );
  }
}
