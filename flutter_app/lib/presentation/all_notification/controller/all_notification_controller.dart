import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/notification_response_model.dart';

class AllNotificationController extends GetxController {
  final SecureApiController secureApiController;
  AllNotificationController({required this.secureApiController});

  final scrollController = ScrollController();

  RxBool isLoading = false.obs;
  RxBool isMoreLoading = false.obs;

  RxList<Notifications> allNotifications = <Notifications>[].obs;
  RxString notification = ''.obs;

  int currentPage = 1;
  int lastPage = 1;
  int perPage = 10;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
    _initScrollListener();
  }

  void _initScrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        loadMoreNotifications();
      }
    });
  }

  Future<void> loadNotifications({bool isLoadMore = false}) async {
    if (isLoadMore) {
      isMoreLoading.value = true;
    } else {
      isLoading.value = true;
      currentPage = 1;
    }
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getNotification(
        page: currentPage,
        perPage: perPage,
      );

      if (response.status == true) {
        lastPage = response.meta?.lastPage ?? 1;
        notification.value = response.meta?.unreadCount.toString() ?? '';
        if (isLoadMore) {
          allNotifications.addAll(response.data ?? []);
        } else {
          allNotifications.assignAll(response.data ?? []);
        }
      }
    } catch (_) {
    } finally {
      if (isLoadMore) {
        isMoreLoading.value = false;
      } else {
        isLoading.value = false;
      }
    }
  }

  Future<void> loadMarkAllAsReadNotifications({String? id}) async {
    isLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getMarkAllAsRead(id: id);
      if (response.status == true) {
        ToastService.showSuccess(
          response.message ?? "notification.markAsRead".trns(),
        );
        await loadNotifications();
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreNotifications() async {
    if (currentPage < lastPage && !isMoreLoading.value) {
      currentPage++;
      await loadNotifications(isLoadMore: true);
    }
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }
}
