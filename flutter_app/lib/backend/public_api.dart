
import 'package:xanzu/common/model/common_success_model.dart';
import 'package:xanzu/presentation/all_providers/model/all_providers_response_model.dart';
import 'package:xanzu/presentation/authentication/signup_step/add_mobile_number/model/add_mobile_number_model.dart';
import 'package:xanzu/presentation/provider_details/model/provider_dertails_response_model.dart';

import '../common/model/common_filter_response_model.dart';
import '../common/model/country_model.dart';
import '../common/model/model_for_filter.dart';
import '../common/model/register_field_response_model.dart';
import '../common/model/settings_model.dart';
import '../presentation/all_product_review/model/product_review_details_response_model.dart';
import '../presentation/authentication/add_new_password/model/change_password_response_model.dart';
import '../presentation/authentication/login/model/login_request_model.dart';
import '../presentation/authentication/login/model/login_response_model.dart';
import '../presentation/authentication/onboarding/model/onboarding_response_model.dart';
import '../presentation/authentication/signup_step/add_personal_info/model/register_request_model.dart';
import '../presentation/authentication/signup_step/add_personal_info/model/register_response_model.dart';
import '../presentation/authentication/signup_step/verify_phone_otp/model/verify_register_otp_response_model.dart';
import '../presentation/home/model/home_response_model.dart';
import '../presentation/language/model/change_language_response_model.dart';
import '../presentation/language/model/language_list_response_model.dart';
import '../presentation/popular_brand/model/popular_brand_response_model.dart';
import '../presentation/product/model/product_filter_model.dart';
import '../presentation/product/model/product_response_model.dart';
import '../presentation/product_details/model/product_details_response_model.dart';
import '../presentation/trending_category/model/trending_category_response_model.dart';
import 'dio_client.dart';
import 'links.dart';
import 'method_types.dart';

class PublicApi {
  final DioClient client;

  PublicApi({required this.client});

  Future<OnboardingResponseModel> getOnboardingData() {
    return client.request(
      path: Links.onboardingPages,
      method: MethodType.get,
      parse: OnboardingResponseModel.fromJson,
    );
  }

  Future<AddMobileNumberResponseModel> addMobileNumber({
    required String dialCode,
    required String phoneNumber,
  }) async {
    return await client.request(
      path: Links.registerOtpSend,
      method: MethodType.post,
      parse: AddMobileNumberResponseModel.fromJson,
      payload: {"dial_code": dialCode, "phone": phoneNumber},
    );
  }

  Future<VerifyResgisterFieldResponseModel> verifyRegisterOtp({
    required String dialCode,
    required String phoneNumber,
    required String otp,
  }) async {
    return await client.request(
      path: Links.registerOtpVerify,
      method: MethodType.post,
      parse: VerifyResgisterFieldResponseModel.fromJson,
      payload: {"dial_code": dialCode, "phone": phoneNumber, "otp": otp},
    );
  }

  Future<RegisterResponseModel> register({
    required RegisterRequestModel request,
  }) async {
    return await client.request(
      path: Links.register,
      method: MethodType.post,
      parse: RegisterResponseModel.fromJson,
      payload: request.toJson(),
    );
  }

  Future<LoginResponseModel> login({required LoginRequestModel request}) {
    return client.request(
      path: Links.login,
      method: MethodType.post,
      parse: LoginResponseModel.fromJson,
      payload: request.toJson(),
    );
  }

  Future<CommonSuccessModel> forgotPassword({required String email}) {
    return client.request(
      path: Links.forgotPassword,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {'email': email},
    );
  }

  Future<CommonSuccessModel> verifyOtp({
    required String email,
    required String otp,
  }) {
    return client.request(
      path: Links.verifyOtp,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: {'email': email, 'otp': otp},
    );
  }

  Future<CommonSuccessModel> changePassword({
    required ChangePasswordResponseModel request,
  }) {
    return client.request(
      path: Links.resetPassword,
      method: MethodType.post,
      parse: CommonSuccessModel.fromJson,
      payload: request.toJson(),
    );
  }

  Future<LanguageListResponseModel> getLanguage() {
    return client.request(
      path: Links.getLanguages,
      method: MethodType.get,
      parse: LanguageListResponseModel.fromJson,
    );
  }

  Future<ChangeLanguageListResponseModel> changeLanguage({
    required String locale,
  }) {
    return client.request(
      path: "${Links.changeLanguage}$locale",
      method: MethodType.get,
      parse: ChangeLanguageListResponseModel.fromJson,
    );
  }

  Future<CountryModelResponse> getCountry() {
    return client.request(
      path: Links.getCountries,
      method: MethodType.get,
      parse: CountryModelResponse.fromJson,
    );
  }

  Future<SettingResponseModel> getSettings() {
    return client.request(
      path: Links.getSettings,
      method: MethodType.get,
      parse: SettingResponseModel.fromJson,
    );
  }

  Future<RegisterFieldResponseModel> getRegistrationField() {
    return client.request(
      path: Links.registrationField,
      method: MethodType.get,
      parse: RegisterFieldResponseModel.fromJson,
    );
  }

  Future<HomeResponseModel> getHomeData() async {
    return await client.request(
      path: Links.home,
      method: MethodType.get,
      parse: HomeResponseModel.fromJson,
    );
  }

  Future<TrendingCategoryResponseModel> getCategoryData() async {
    return await client.request(
      path: Links.trendingCategories,
      method: MethodType.get,
      parse: TrendingCategoryResponseModel.fromJson,
    );
  }

  Future<PopularBrandResponseModel> getPopularBrandData() async {
    return await client.request(
      path: Links.popularBrands,
      method: MethodType.get,
      parse: PopularBrandResponseModel.fromJson,
    );
  }

  Future<AllProvidersResponseModel> getAllProviders() async {
    return await client.request(
      path: Links.getAllProviders,
      method: MethodType.get,
      parse: AllProvidersResponseModel.fromJson,
    );
  }

  Future<ProviderDetailsResponseModel> getAllProviderDetails(
    int providerId,
  ) async {
    return await client.request(
      path: "${Links.providerDetails}$providerId",
      method: MethodType.get,
      parse: ProviderDetailsResponseModel.fromJson,
    );
  }

  Future<CommonFilterResponseModel> getFilterData(ModelForFilter filter) async {
    return await client.request(
      path: Links.getFilterData,
      method: MethodType.get,
      parse: CommonFilterResponseModel.fromJson,
      queryParams: filter.toJson(),
    );
  }

  Future<ProductResponseModel> getProduct(ProductFilterModel filter) async {
    return await client.request(
      path: Links.getProductData,
      method: MethodType.get,
      queryParams: filter.toJson(),
      parse: ProductResponseModel.fromJson,
    );
  }

  Future<ProductDetailsResponseModel> getProductDetails(int id) async {
    return await client.request(
      path: "${Links.getProductDetails}/$id",
      method: MethodType.get,
      parse: ProductDetailsResponseModel.fromJson,
    );
  }

  Future<ProductReviewDetailsResponseModel> getProductReview(
    int id, {
    int page = 1,
    int perPage = 20,
  }) async {
    return await client.request(
      path: Links.getProductReview(id),
      method: MethodType.get,
      queryParams: {'page': page, 'per_page': perPage},
      parse: ProductReviewDetailsResponseModel.fromJson,
    );
  }
}
