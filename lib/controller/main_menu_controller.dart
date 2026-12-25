import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:splash_screen/menu/home.dart';
import 'package:splash_screen/menu/insert.dart';
import 'package:splash_screen/menu/profile.dart';
import 'package:splash_screen/menu/update.dart';

class MainMenuController extends GetxController{
  static MainMenuController get to => Get.find<MainMenuController>();

  final RxInt selectedIndex = 0.obs;

  final List<Widget> listPages = [
    Home(),
    Insert(),
    Update(),
    Profile()
  ];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}