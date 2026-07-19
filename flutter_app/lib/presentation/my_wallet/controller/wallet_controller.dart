import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/secure_api_controller.dart';
import 'package:xanzu/presentation/all_transaction/model/all_transaction_response_model.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/presentation/my_wallet/model/upcoming_installment_reponse_model.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../custom_bottom_navbar/controller/bottom_navbar_controller.dart';

class WalletController extends GetxController {
  static const int upcomingInstallmentPreviewPerPage = 3;
  static const int upcomingInstallmentListPerPage = 15;

  final SecureApiController secureApiController;
  final HomeController homeController;

  WalletController({
    required this.secureApiController,
    required this.homeController,
  });

  final isLoading = false.obs;
  final isInstallmentsLoading = false.obs;
  final isUpcomingInstallmentsPageLoading = false.obs;
  final isUpcomingInstallmentsLoadingMore = false.obs;
  final isLoadingMore = false.obs;
  final RxString balance = "0.00".obs;
  final RxList<Transaction> transactions = <Transaction>[].obs;
  final RxList<UpcomingOrderList> upcomingInstallments =
      <UpcomingOrderList>[].obs;
  final RxList<UpcomingOrderList> allUpcomingInstallments =
      <UpcomingOrderList>[].obs;
  final ScrollController transactionScrollController = ScrollController();
  final ScrollController upcomingInstallmentScrollController =
      ScrollController();
  int currentPage = 1;
  int lastPage = 1;
  int upcomingInstallmentPage = 1;
  int upcomingInstallmentLastPage = 1;
  int upcomingInstallmentTotal = 0;

  @override
  void onInit() {
    super.onInit();
    transactionScrollController.addListener(_scrollListener);
    upcomingInstallmentScrollController.addListener(
      _upcomingInstallmentScrollListener,
    );
    refreshWalletData();
  }

  @override
  void onClose() {
    transactionScrollController.removeListener(_scrollListener);
    transactionScrollController.dispose();
    upcomingInstallmentScrollController.removeListener(
      _upcomingInstallmentScrollListener,
    );
    upcomingInstallmentScrollController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (!transactionScrollController.hasClients) return;

    if (transactionScrollController.position.pixels >=
            transactionScrollController.position.maxScrollExtent - 200 &&
        !isLoadingMore.value) {
      fetchBalance(isLoadMore: true);
    }
  }

  void _upcomingInstallmentScrollListener() {
    if (!upcomingInstallmentScrollController.hasClients) return;

    if (upcomingInstallmentScrollController.position.pixels >=
            upcomingInstallmentScrollController.position.maxScrollExtent - 200 &&
        !isUpcomingInstallmentsLoadingMore.value) {
      fetchUpcomingInstallmentsPage(isLoadMore: true);
    }
  }

  Future<void> fetchBalance({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (currentPage >= lastPage) return;
      isLoadingMore.value = true;
    } else {
      isLoading.value = true;
      currentPage = 1;
      lastPage = 1;
    }

    try {
      await secureApiController.ensureInitialized();
      final requestPage = isLoadMore ? currentPage + 1 : 1;
      final response = await secureApiController.api!.getWallet(
        page: requestPage,
        perPage: 10,
      );

      if (response.status == true) {
        balance.value = response.data?.balance ?? "0.00";
        final items = response.data?.transactions ?? [];

        if (isLoadMore) {
          transactions.addAll(items);
        } else {
          transactions.assignAll(items);
        }

        currentPage = response.meta?.currentPage ?? requestPage;
        lastPage = response.meta?.lastPage ?? currentPage;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      if (isLoadMore) {
        isLoadingMore.value = false;
      } else {
        isLoading.value = false;
      }
    }
  }

  Future<void> getUpcomingInstallments() async {
    isInstallmentsLoading.value = true;
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.getUpcomingInstallments(
        page: 1,
        perPage: upcomingInstallmentPreviewPerPage,
      );

      if (response.status == true) {
        upcomingInstallments.assignAll(response.upcomingOrders ?? []);
        upcomingInstallmentTotal = response.meta?.total ?? 0;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isInstallmentsLoading.value = false;
    }
  }

  Future<void> fetchUpcomingInstallmentsPage({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (upcomingInstallmentPage >= upcomingInstallmentLastPage) return;
      isUpcomingInstallmentsLoadingMore.value = true;
    } else {
      isUpcomingInstallmentsPageLoading.value = true;
      upcomingInstallmentPage = 1;
      upcomingInstallmentLastPage = 1;
      allUpcomingInstallments.clear();
    }

    try {
      await secureApiController.ensureInitialized();
      final requestPage = isLoadMore ? upcomingInstallmentPage + 1 : 1;
      final response = await secureApiController.api!.getUpcomingInstallments(
        page: requestPage,
        perPage: upcomingInstallmentListPerPage,
      );

      if (response.status == true) {
        final items = response.upcomingOrders ?? [];

        if (isLoadMore) {
          allUpcomingInstallments.addAll(items);
        } else {
          allUpcomingInstallments.assignAll(items);
        }

        upcomingInstallmentPage = response.meta?.currentPage ?? requestPage;
        upcomingInstallmentLastPage =
            response.meta?.lastPage ?? upcomingInstallmentPage;
        upcomingInstallmentTotal =
            response.meta?.total ?? allUpcomingInstallments.length;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      if (isLoadMore) {
        isUpcomingInstallmentsLoadingMore.value = false;
      } else {
        isUpcomingInstallmentsPageLoading.value = false;
      }
    }
  }

  Future<void> refreshWalletData() async {
    await Future.wait([fetchBalance(), getUpcomingInstallments()]);
  }

  bool get hasMoreUpcomingInstallments {
    return upcomingInstallmentTotal > upcomingInstallments.length;
  }

  void gotoInstallmentPayment(UpcomingOrderList installment) {
    final order = installment.order;
    if (order == null) return;
    Get.toNamed(BaseRoute.bnplPayment, arguments: {'order': order});
  }


  void gotoDeposit() {
    if (!homeController.isAddMoneyActive) {
      ToastService.showError('empty.depositInactive'.trns());
      return;
    }
    if (kDebugMode) {
      debugPrint("isKycVerified: ${homeController.kycNotVerified}");
    }
    if (kDebugMode) {
      debugPrint("isAddMoneyKycActive: ${homeController.isAddMoneyKycActive}");
    }
    if (homeController.kycNotVerified && !homeController.isAddMoneyKycActive) {
      ToastService.showError('empty.kycBuyerNotActive'.trns());
      return;
    }

    Get.toNamed(BaseRoute.addMoney);
  }

  void gotoVirtualCard() {
    Get.find<BottomNavController>().currentIndex.value = 2;
  }
}
