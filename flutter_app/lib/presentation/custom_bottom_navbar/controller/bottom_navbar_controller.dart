import 'package:get/get.dart';

import '../../../app/routes/routes.dart';
import '../../../common/controller/user_controller/user_controller.dart';

class BottomNavController extends GetxController {
  final currentIndex = 0.obs;

  Future<void> changeIndex(int index) async {
    if (index == currentIndex.value) return;
    if (index == 0) {
      currentIndex.value = index;
      return;
    }

    final userController = Get.find<UserController>();
    final hasAccess = await userController.hasAuthorizedAccess();
    if (!hasAccess) {
      Get.toNamed(BaseRoute.loginOrSignUpRequired);
      return;
    }
    currentIndex.value = index;
  }
}
