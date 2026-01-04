
import '/screen/languege/controller/languege_controller.dart';
import '/screen/navbar/controller/navbar_controller.dart';
import '/screen/permission/controller/permission_controller.dart';
import '/util/preferences_util.dart';
import 'package:get/get.dart';

Future<void> init() async {
  await PreferencesUtil.init();

  final languageController = LanguageController();
  Get.lazyPut(() => languageController, fenix: true);

  final permissonController = PermissionController();
  Get.lazyPut(() => permissonController, fenix: true);
  
  final navbarController = NavbarController();
  Get.lazyPut(() => navbarController, fenix: true);
}
