import 'package:get/get.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/auth_persist_data.dart';
import '../../../../backend/secure_api_controller.dart';
import '../../../../common/controller/user_controller/user_controller.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';

class LogOutController extends GetxController {
  final controller = Get.find<SecureApiController>();

  final RxBool isLoading = false.obs;

  Future<void> logOut() async {
    await controller.ensureInitialized();
    isLoading.value = true;
    try {
      final response = await controller.api!.logOut();
      if (response.status == true) {
        await AuthPersistData().deleteAuthData();
        controller.clearSession();
        if (Get.isRegistered<UserController>()) {
          Get.find<UserController>().clearUserState();
        }
        ToastService.showSuccess(
          response.message ?? "logout.logoutSuccess".trns(),
        );
        Get.offAllNamed(BaseRoute.dashboard);
      } else {
        ToastService.showError(
          response.message ?? "logout.logoutFailed".trns(),
        );
      }
    } catch (e) {
      await AuthPersistData().deleteAuthData();
      controller.clearSession();
      if (Get.isRegistered<UserController>()) {
        Get.find<UserController>().clearUserState();
      }
      ToastService.showSuccess("logout.logoutSuccess".trns());
      Get.offAllNamed(BaseRoute.dashboard);
    } finally {
      isLoading.value = false;
    }
  }
}
