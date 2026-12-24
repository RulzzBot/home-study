import 'package:get/get.dart';
import 'package:splash_screen/pages/main_menu_pages.dart';
import 'package:splash_screen/splash/home_screen.dart';
import 'package:splash_screen/splash/splash_screen.dart';
import 'package:splash_screen/splash_animated/home_a.dart';
import 'package:splash_screen/splash_animated/login_a.dart';
import 'package:splash_screen/splash_animated/splash_a.dart';

class Routes {
  static const String splashScreen = '/splashScreen';
  static const String homeScreen = '/homeScreen';
  static const String splashAnimated = '/splashAnimated';
  static const String homeAnimated = '/homeAnimated';
  static const String login = '/login';
  static const String MainMenu = '/MainMenu';


  static final pages = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: splashAnimated, page: () => SplashA()),
    GetPage(name: homeAnimated, page: () => HomeA()),
    GetPage(name: login, page: () => LoginA()),
    GetPage(name: MainMenu, page: () => MainMenuPages()),
  ];
}