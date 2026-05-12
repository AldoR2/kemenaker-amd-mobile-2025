import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingController extends GetxController {
  static const String keyFirstInstall = "first_install";

  Future<bool> isFirstInstall() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(keyFirstInstall) ?? true;
  }

  Future<void> setNotFirstInstall() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(keyFirstInstall, false);
  }
}
