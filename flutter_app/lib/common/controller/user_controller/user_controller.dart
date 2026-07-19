import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/model/user_response_model.dart';

import '../../../app/routes/routes.dart';
import '../../../backend/secure_api_controller.dart';

class UserController extends GetxController {
  final SecureApiController secureApiController;

  UserController({required this.secureApiController});

  final RxBool isLoading = false.obs;
  final Rxn<User> user = Rxn<User>();
  final RxInt statusCode = 401.obs;
  final RxBool hasCheckedUser = false.obs;

  Future<void>? _loadUserFuture;

  bool get isAuthorized => statusCode.value == 200;

  Future<void> loadUser({bool forceRefresh = false}) async {
    if (_loadUserFuture != null) {
      await _loadUserFuture;
      if (!forceRefresh) {
        return;
      }
    }

    if (hasCheckedUser.value && !forceRefresh) {
      return;
    }

    _loadUserFuture = _loadUserInternal();
    await _loadUserFuture;
    _loadUserFuture = null;
  }

  Future<void> _loadUserInternal() async {
    isLoading.value = true;
    try {
      await secureApiController.ensureInitialized();
      if (secureApiController.api == null) {
        statusCode.value = 401;
        user.value = null;
        hasCheckedUser.value = true;
        return;
      }

      final response = await secureApiController.api!.getUser();
      statusCode.value =
          response.statusCode ?? (response.status == true ? 200 : 401);
      if (statusCode.value == 200) {
        user.value = response.data;
      } else {
        user.value = null;
      }
      hasCheckedUser.value = true;
    } catch (e) {
      statusCode.value = 401;
      user.value = null;
      hasCheckedUser.value = true;
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> hasAuthorizedAccess({bool forceRefresh = false}) async {
    await loadUser(forceRefresh: forceRefresh);
    return isAuthorized;
  }

  Future<void> handleProtectedNavigation(
    String route, {
    dynamic arguments,
  }) async {
    final hasAccess = await hasAuthorizedAccess();
    if (hasAccess) {
      Get.toNamed(route, arguments: arguments);
    } else {
      Get.toNamed(BaseRoute.loginOrSignUpRequired);
    }
  }

  void clearUserState() {
    user.value = null;
    statusCode.value = 401;
    hasCheckedUser.value = false;
  }
}
