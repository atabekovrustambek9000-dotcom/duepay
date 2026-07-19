import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;
import 'package:xanzu/presentation/payment_option/model/coupon_response_model.dart';
import '../common/model/common_success_model.dart';
import '../common/model/user_response_model.dart';
import '../presentation/add_money/model/add_money_method_response_model.dart';
import '../presentation/add_money/model/add_money_response_model.dart';
import '../presentation/address_book/model/address_model.dart';
import '../presentation/address_book/model/shipping_address_response_model.dart';
import '../presentation/all_notification/model/notification_response_model.dart';
import '../presentation/all_payment_option/model/split_response_model.dart';
import '../presentation/all_transaction/model/all_transaction_response_model.dart';
import '../presentation/all_transaction/model/all_transaction_type.dart';
import '../presentation/authentication/two_fa_verification/model/generate_two_fa_response_model.dart';
import '../presentation/bnpl_installment_payment/model/bnpl_payment_response_model.dart';
import '../presentation/kyc/model/kyc_history_response_model.dart';
import '../presentation/kyc/model/kyc_response_model.dart';
import '../presentation/my_order/model/all_order_response_model.dart';
import '../presentation/my_ticket/model/ticket_message_response_model.dart';
import '../presentation/my_ticket/model/ticket_response_model.dart';
import '../presentation/my_wallet/model/my_wallet_response_model.dart';
import '../presentation/my_wallet/model/upcoming_installment_reponse_model.dart';
import '../presentation/order_details/model/order_details_response_model.dart';
import '../presentation/payment_option/model/order_now_request_model.dart';
import '../presentation/payment_option/model/payment_response_model.dart';
import '../presentation/referral/model/referral_list_response_model.dart';
import '../presentation/referral/model/referral_success_response.dart';
import '../presentation/referral/model/referral_tree_resonse_model.dart';
import '../presentation/virtual_card/model/card_application_field_model.dart';
import '../presentation/virtual_card/model/card_transaction_response_model.dart';
import 'dio_client.dart';
import 'links.dart';
import 'method_types.dart';

class SecureApi {
  final DioClient client;

  SecureApi({required this.client});

  Future<CommonSuccessModel> emailVerification({required String email}) {
    return client.request(
      path: Links.emailVerification,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {'email': email},
    );
  }

  Future<CommonSuccessModel> emailVerifyOtp({
    required String email,
    required String otp,
  }) {
    return client.request(
      path: Links.emailVerificationOtp,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {'email': email, 'otp': otp},
    );
  }

  Future<UserResponseModel> getUser() {
    return client.request(
      path: Links.user,
      method: MethodType.get,
      parse: UserResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> setupFcm({
    required String fcmToken,
    required String deviceId,
    required String deviceType,
  }) {
    return client.request(
      path: Links.fcmToken,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {
        'fcm_token': fcmToken,
        "device_id": deviceId,
        "device_type": deviceType,
      },
    );
  }

  Future<SplitResponseModel> getSplit({
    required double amount,
    String? couponCode,
  }) async {
    return await client.request(
      path: Links.getSplitData,
      method: MethodType.get,
      parse: SplitResponseModel.fromJson,
      queryParams: {'amount': amount, 'coupon_code': ?couponCode},
    );
  }

  Future<MyWalletResponseModel> getWallet({
    int page = 1,
    int perPage = 10,
  }) async {
    return await client.request(
      path: Links.wallets,
      method: MethodType.get,
      parse: MyWalletResponseModel.fromJson,
      queryParams: {'page': page, 'per_page': perPage},
    );
  }

  Future<UpcomingInstallmentResponseModel> getUpcomingInstallments({
    int page = 1,
    int perPage = 10,
  }) async {
    return await client.request(
      path: Links.upcomingInstallments,
      method: MethodType.get,
      parse: UpcomingInstallmentResponseModel.fromJson,
      queryParams: {'page': page, 'per_page': perPage},
    );
  }

  Future<CardTransactionResponseModel> getCard({
    int page = 1,
    int perPage = 10,
  }) async {
    return await client.request(
      path: Links.cardTransactions,
      method: MethodType.get,
      parse: CardTransactionResponseModel.fromJson,
      queryParams: {'page': page, 'per_page': perPage},
    );
  }

  Future<CommonSuccessModel> applyForCard(
    CardApplicationFieldModel fieldModel,
  ) async {
    return await client.request(
      path: Links.applyCard,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: fieldModel.toJson(),
    );
  }

  Future<ShippingAddressResponseModel> getShippingAddress() async {
    return await client.request(
      path: Links.addressList,
      method: MethodType.get,
      parse: ShippingAddressResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> addShippingAddress({
    required AddressModel request,
  }) {
    return client.request(
      path: Links.createAddress,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: request.toJson(),
    );
  }

  Future<CommonSuccessModel> updateShippingAddress({
    required int id,
    required AddressModel request,
  }) {
    return client.request(
      path: "${Links.updateAddress}/$id",
      method: MethodType.patch,
      parse: CommonSuccessModel.fromJson,
      payload: request.toJson(),
    );
  }

  Future<CommonSuccessModel> deleteShippingAddress({required int id}) {
    return client.request(
      path: "${Links.deleteAddress}/$id",
      method: MethodType.delete,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<NotificationResponseModel> getNotification({
    required int page,
    required int perPage,
  }) {
    return client.request(
      path: Links.notifications,
      method: MethodType.get,
      parse: NotificationResponseModel.fromJson,
      payload: {'page': page, 'per_page': perPage},
    );
  }

  Future<CommonSuccessModel> getMarkAllAsRead({String? id}) {
    return client.request(
      path: "${Links.markAsReadNotification}${id != null ? '/$id' : ''}",
      method: MethodType.get,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<AddMoneyMethodResponseModel> getAddMoneyMethod({String? kycKey}) {
    return client.request(
      path: Links.getAddMoneyMethod,
      method: MethodType.get,
      parse: AddMoneyMethodResponseModel.fromJson,
      payload: {if (kycKey != null && kycKey.isNotEmpty) 'kycKey': kycKey},
    );
  }

  Future<AddMoneyResponseModel> submitAddMoney({required FormData request}) {
    return client.request(
      path: Links.getAddMoneyMethod,
      method: MethodType.post,
      parse: AddMoneyResponseModel.fromJson,
      payload: request,
    );
  }

  Future<AllTransactionResponseModel> getAllTransaction({
    required int page,
    required int perPage,
    String? query,
    String? type,
    String? walletId,
    String? status,
    String? date,
  }) {
    return client.request(
      path: Links.allTransactions,
      method: MethodType.get,
      parse: AllTransactionResponseModel.fromJson,
      payload: {
        'page': page,
        'per_page': perPage,
        if (query != null && query.isNotEmpty) 'search': query,
        if (type != null && type.isNotEmpty) 'type': type,
        if (walletId != null && walletId.isNotEmpty) 'wallet_id': walletId,
        if (status != null && status.isNotEmpty) 'status': status,
        if (date != null && date.isNotEmpty) 'date': date,
      },
    );
  }

  Future<TransactionTypeResponseModel> getTransactionType() {
    return client.request(
      path: Links.transactionTypes,
      method: MethodType.get,
      parse: TransactionTypeResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> logOut() {
    return client.request(
      path: Links.logout,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<PaymentResponseModel> orderNow({
    required OrderNowRequestModel request,
  }) async {
    final payload = await request.toFormData();


    return client.request(
      path: Links.getOrderData,
      method: MethodType.post,
      parse: PaymentResponseModel.fromJson,
      payload: payload,
    );
  }

  Future<CommonSuccessModel> cancelOrder({required int id}) {
    return client.request(
      path: Links.cancelOrder(id),
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<AllOrderResponseModel> getOrderList({
    String? status,
    int? orderNumber,
    int page = 1,
    int perPage = 10,
  }) {
    return client.request(
      path: Links.getOrderData,
      method: MethodType.get,
      parse: AllOrderResponseModel.fromJson,
      queryParams: {
        "page": page,
        "per_page": perPage,
        if (status != null && status.isNotEmpty) "status": status,
        "order_number": ?orderNumber,
      },
    );
  }

  Future<BnplPaymentSuccessResponseModel> bnplPayment({
    required int orderNumber,
    required int itemsId,
    required int installmentId,
    required String paymentMode,
    String? gatewayCode,
    Map<String, dynamic> customFields = const {},
  }) async {
    final payload = FormData();
    payload.fields.add(MapEntry("payment_mode", paymentMode));

    if (gatewayCode != null && gatewayCode.trim().isNotEmpty) {
      payload.fields.add(MapEntry("gateway_code", gatewayCode.trim()));
    }

    for (final entry in customFields.entries) {
      final key = 'customFields[${entry.key}]';
      final value = entry.value;

      if (value is File) {
        payload.files.add(
          MapEntry(
            key,
            await MultipartFile.fromFile(
              value.path,
              filename: path.basename(value.path),
            ),
          ),
        );
        continue;
      }

      if (value != null && value.toString().trim().isNotEmpty) {
        payload.fields.add(MapEntry(key, value.toString().trim()));
      }
    }

    return client.request(
      path: Links.payBnpl(orderNumber, itemsId, installmentId),
      method: MethodType.post,
      parse: BnplPaymentSuccessResponseModel.fromJson,
      payload: payload,
    );
  }

  Future<OrderDetailsResponseModel> getOrderDetails({required String id}) {
    return client.request(
      path: '${Links.getOrderDetails}$id',
      method: MethodType.get,
      parse: OrderDetailsResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> addProductReview({
    required int orderNumber,
    required int orderItemId,
    required int rating,
    required String review,
    List<String> attachments = const [],
  }) async {
    final files = <MultipartFile>[];

    for (final filePath in attachments) {
      if (filePath.trim().isEmpty) continue;
      files.add(
        await MultipartFile.fromFile(
          filePath,
          filename: path.basename(filePath),
        ),
      );
    }

    final payload = FormData.fromMap({
      "order_item_id": orderItemId,
      "rating": rating,
      "review": review,
      if (files.isNotEmpty) "attachments[]": files,
    });
    return await client.request(
      path: Links.giveProductReview(orderNumber),
      method: MethodType.post,
      payload: payload,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<CommonSuccessModel> settingsPasswordChange({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) {
    return client.request(
      path: Links.changePassword,
      method: MethodType.post,
      payload: {
        "current_password": currentPassword,
        "password": password,
        "password_confirmation": passwordConfirmation,
      },
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<CommonSuccessModel> deleteUserAccount({required String reason}) {
    return client.request(
      path: Links.deleteAccount,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {"reason": reason},
    );
  }

  Future<KycResponseModel> getKyc() {
    return client.request(
      path: Links.kyc,
      method: MethodType.get,
      parse: KycResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> submitKyc(FormData payload) {
    return client.request(
      path: Links.kyc,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: payload,
    );
  }

  Future<KycHistoryResponseModel> kycHistory() {
    return client.request(
      path: Links.kycHistory,
      method: MethodType.get,
      parse: KycHistoryResponseModel.fromJson,
    );
  }

  Future<ReferralResponseModel> getReferral() {
    return client.request(
      path: Links.referral,
      method: MethodType.get,
      parse: ReferralResponseModel.fromJson,
    );
  }

  Future<ReferralListResponseModel> getReferralList() {
    return client.request(
      path: Links.referralList,
      method: MethodType.get,
      parse: ReferralListResponseModel.fromJson,
    );
  }

  Future<ReferralTreeResponseModel> getReferralTree() {
    return client.request(
      path: Links.referralTree,
      method: MethodType.get,
      parse: ReferralTreeResponseModel.fromJson,
    );
  }

  Future<TicketResponseModel> getTicket() {
    return client.request(
      path: Links.ticket,
      method: MethodType.get,
      parse: TicketResponseModel.fromJson,
      payload: {'per_page': 1000},
    );
  }

  Future<CommonSuccessModel> createNewTicket(FormData payload) {
    return client.request(
      path: Links.newTicket,
      method: MethodType.post,
      payload: payload,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<TicketMessageResponseModel> ticketMessage({required String id}) {
    return client.request(
      path: '${Links.ticketMessage}$id',
      method: MethodType.get,
      parse: TicketMessageResponseModel.fromJson,
    );
  }

  Future<CommonSuccessModel> replyTicket({
    required FormData payload,
    required String id,
  }) {
    return client.request(
      path: '${Links.replyTicket}$id',
      method: MethodType.post,
      payload: payload,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<CommonSuccessModel> markAsComplete({required String id}) {
    return client.request(
      path: '${Links.markAsCompleted}$id',
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
    );
  }

  Future<CouponResponseModel> getCouponData({required String id}) {
    return client.request(
      path: '${Links.getCouponData}$id',
      method: MethodType.get,
      parse: CouponResponseModel.fromJson,
    );
  }

  Future<GenerateTwoFaResponseModel> generate2fa({
    required String status,
    String? password,
  }) {
    return client.request(
      path: "${Links.generate2fa}$status",
      method: MethodType.post,
      parse: GenerateTwoFaResponseModel.fromJson,
      payload: {'one_time_password': ?password},
    );
  }

  Future<GenerateTwoFaResponseModel> verify2Fa({required String otp}) {
    return client.request(
      path: Links.verify2fa,
      method: MethodType.post,
      parse: GenerateTwoFaResponseModel.fromJson,
      payload: {'code': otp},
    );
  }

  Future<CommonSuccessModel> updateUserSetting(FormData payload) {
    return client.request(
      path: Links.profileSettings,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: payload,
    );
  }
}
