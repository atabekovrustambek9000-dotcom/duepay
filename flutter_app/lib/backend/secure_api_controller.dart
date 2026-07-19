import 'package:get/get.dart';
import 'auth_persist_data.dart';
import 'dio_client.dart';
import 'links.dart';
import 'secure_api.dart';


class SecureApiController extends GetxController {
  SecureApi? api;
  bool isInitialized = false;

  @override
  void onInit() {
    super.onInit();
    initApi();
  }

  Future<void> initApi() async {
    try {
      final authData = await AuthPersistData().getAuthData();
      final client = DioClient(baseUrl: Links.baseUrl);
      client.setToken(authData.token);
      api = SecureApi(client: client);
      isInitialized = true;
    } catch (e) {
      api = null;
      isInitialized = false;
      Get.log("Initialization error: $e");
    }
  }

  Future<void> ensureInitialized() async {
    if (!isInitialized) {
      await initApi();
    }
  }

  Future<void> refreshSession() async {
    api = null;
    isInitialized = false;
    await initApi();
  }

  void clearSession() {
    api = null;
    isInitialized = false;
  }
}
