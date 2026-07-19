import 'package:get/get.dart';

import '../../../common/controller/settings_controller/settings_controller.dart';
import '../../../common/controller/user_controller/user_controller.dart';

class ProfileController extends GetxController {
  final UserController userController;
  final SettingsController settingsController;

  ProfileController({
    required this.userController,
    required this.settingsController,
  });

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {}
}
