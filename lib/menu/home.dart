import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:splash_screen/controller/main_menu_controller.dart';
import 'package:splash_screen/controller/siswa_controller.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final controller = Get.put(SiswaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        toolbarHeight: 75,
        title: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(
                  'assets/graduation.png',
                  height: 30,
                  width: 30,
                ),
              ),
              const SizedBox(width: 15),
              const Text(
                "Manajemen Siswa",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Obx(
        () => RefreshIndicator(
          color: Colors.white,
          triggerMode: RefreshIndicatorTriggerMode.anywhere,
          displacement: 20,
          edgeOffset: 0,
          backgroundColor: Colors.blue,
          onRefresh: controller.onRefresh,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: controller.siswaList.length,
            itemBuilder: (context, index) {
              final siswa = controller.siswaList[index];
              return Dismissible(
                key: ValueKey(siswa.nama),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                  ),
                ),
                onDismissed: (direction) {
                  controller.siswaList.removeAt(index);
                  Get.snackbar(
                    'Siswa Dihapus',
                    'Siswa ${siswa.nama} berhasil dihapus',
                  );
                },
                child: Card(
                  elevation: 3,
                  margin: const EdgeInsets.all(8),
                  child: GestureDetector(
                    onLongPressStart: (details) async {
                      final posisi = details.globalPosition;
                      final size = MediaQuery.of(context).size;
                      final pilihann = await showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          posisi.dx,
                          posisi.dy,
                          size.width - posisi.dx,
                          size.height - posisi.dy,
                        ),
                        items: const [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Update Siswa'),
                          ),
                          PopupMenuItem(
                            value: 'hapus',
                            child: Text('Hapus Siswa'),
                          ),
                        ],
                      );
                      if (pilihann == 'edit') {
                        controller.selectedSiswa.value = siswa;
                        Get.find<MainMenuController>().changePage(2);
                      } else if (pilihann == 'hapus') {
                        controller.siswaList.removeAt(index);
                        Get.snackbar(
                          'Siswa Dihapus',
                          'Siswa ${siswa.nama} berhasil dihapus',
                        );
                      }
                    },
                    child: ListTile(
                      onTap: () {
                        controller.selectedSiswa.value = siswa;
                        Get.find<MainMenuController>().changePage(2);
                      },
                      leading: SizedBox(
                        width: 50,
                        height: 50,
                        child: Image.asset(
                          siswa.pp,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(siswa.nama),
                      subtitle: Text('Kelass ${siswa.kelas} - ${siswa.jurusan}'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
