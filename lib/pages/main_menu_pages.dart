import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:splash_screen/controller/main_menu_controller.dart';
import 'package:splash_screen/controller/siswa_controller.dart';


class MainMenuPages extends StatelessWidget {
  MainMenuPages({super.key});
  final siswaController = Get.put(SiswaController());
  final controller = Get.put(MainMenuController());

  @override
  Widget build(BuildContext context) {
    return Obx( () => Scaffold(
      body: IndexedStack(
        index: controller.selectedIndex.value,
        children: controller.listPages,
      ),
      bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.blue.shade400,
          unselectedItemColor: Colors.grey,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changePage,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.add_outlined), label: "Insert"),
            BottomNavigationBarItem(icon: Icon(Icons.update_outlined), label: "Update"),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
          ]
      ),
    ));
  }
}
