import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';

class AddReviewController extends GetxController {
  final SecureApiController secureApiController;
  final int orderNumber;
  final int orderItemId;
  final String productName;

  AddReviewController({
    required this.secureApiController,
    required this.orderNumber,
    required this.orderItemId,
    required this.productName,
  });

  final TextEditingController reviewController = TextEditingController();
  final RxInt selectedRating = 5.obs;
  final RxBool isSubmitting = false.obs;
  final RxList<String> attachments = <String>[].obs;

  void selectRating(int rating) {
    selectedRating.value = rating;
  }

  Future<void> pickAttachments() async {
    final remainingCount = 5 - attachments.length;
    if (remainingCount <= 0) {
      ToastService.showError('productDetails.maxReviewImages'.trns());
      return;
    }

    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );

    if (result == null || result.files.isEmpty) return;

    final selectedPaths = result.paths.whereType<String>().toList();
    if (selectedPaths.isEmpty) return;

    attachments.addAll(selectedPaths.take(remainingCount));

    if (selectedPaths.length > remainingCount) {
      ToastService.showError('productDetails.onlyFiveImages'.trns());
    }
  }

  void removeAttachment(String path) {
    attachments.remove(path);
  }

  Future<void> submitReview() async {
    if (isSubmitting.value) return;
    if (orderNumber <= 0 || orderItemId <= 0) {
      ToastService.showError('productDetails.invalidReviewRequest'.trns());
      return;
    }

    if (reviewController.text.trim().isEmpty) {
      ToastService.showError('productDetails.writeYourReview'.trns());
      return;
    }

    isSubmitting.value = true;
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.addProductReview(
        orderNumber: orderNumber,
        orderItemId: orderItemId,
        rating: selectedRating.value,
        review: reviewController.text.trim(),
        attachments: attachments.toList(),
      );

      if (response.status == true) {
        ToastService.showSuccess(response.message ?? '');
        Get.back();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    reviewController.dispose();
    super.onClose();
  }
}
