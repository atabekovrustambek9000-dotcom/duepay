class UserResponseModel {
  bool? status;
  String? message;
  User? data;
  int? statusCode;
  dynamic meta;

  UserResponseModel({
    this.status,
    this.message,
    this.data,
    this.statusCode,
    this.meta,
  });

  factory UserResponseModel.fromJson(Map<String, dynamic> json) =>
      UserResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : User.fromJson(json["data"]),
        statusCode: json["status_code"],
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "status_code": statusCode,
    "meta": meta,
  };
}

class User {
  int? id;
  String? avatar;
  String? userType;
  dynamic planId;
  dynamic validityAt;
  String? firstName;
  String? lastName;
  String? country;
  String? phone;
  String? username;
  String? email;
  String? gender;
  dynamic dateOfBirth;
  dynamic city;
  dynamic zipCode;
  dynamic address;
  String? balance;
  int? status;
  String? google2faSecret;
  dynamic closeReason;
  dynamic refId;
  int? kyc;
  bool? twoFa;
  int? depositStatus;
  int? withdrawStatus;
  int? transferStatus;
  int? otpStatus;
  int? referralStatus;
  dynamic otp;
  String? createdAt;
  int? totalSold;
  int? totalPurchased;
  String? totalAmountSold;
  String? totalAmountPurchased;
  int? totalReviews;
  String? avgRating;
  int? showFollowingFollowerList;
  int? acceptProfileChat;
  double? topupBalance;
  dynamic currentPlanId;
  dynamic portfolioId;
  dynamic portfolios;
  dynamic about;
  int? isPopular;
  bool? phoneVerified;
  dynamic phoneVerifiedAt;
  dynamic currentCreditLimitId;
  bool? isEmailVerified;
  bool? bnplEligible;

  User({
    this.id,
    this.avatar,
    this.userType,
    this.planId,
    this.validityAt,
    this.firstName,
    this.lastName,
    this.country,
    this.phone,
    this.username,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.google2faSecret,
    this.city,
    this.zipCode,
    this.address,
    this.balance,
    this.status,
    this.closeReason,
    this.refId,
    this.kyc,
    this.twoFa,
    this.depositStatus,
    this.withdrawStatus,
    this.transferStatus,
    this.otpStatus,
    this.referralStatus,
    this.otp,
    this.createdAt,
    this.totalSold,
    this.totalPurchased,
    this.totalAmountSold,
    this.totalAmountPurchased,
    this.totalReviews,
    this.avgRating,
    this.showFollowingFollowerList,
    this.acceptProfileChat,
    this.topupBalance,
    this.currentPlanId,
    this.portfolioId,
    this.portfolios,
    this.about,
    this.isPopular,
    this.phoneVerified,
    this.phoneVerifiedAt,
    this.currentCreditLimitId,
    this.isEmailVerified,
    this.bnplEligible,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    avatar: json["avatar"],
    userType: json["user_type"],
    planId: json["plan_id"],
    validityAt: json["validity_at"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    country: json["country"],
    phone: json["phone"],
    username: json["username"],
    email: json["email"],
    gender: json["gender"],
    dateOfBirth: json["date_of_birth"],
    google2faSecret: json["google2fa_secret"],
    city: json["city"],
    zipCode: json["zip_code"],
    address: json["address"],
    balance: json["balance"],
    status: json["status"],
    closeReason: json["close_reason"],
    refId: json["ref_id"],
    kyc: json["kyc"],
    twoFa: json["two_fa"],
    depositStatus: json["deposit_status"],
    withdrawStatus: json["withdraw_status"],
    transferStatus: json["transfer_status"],
    otpStatus: json["otp_status"],
    referralStatus: json["referral_status"],
    otp: json["otp"],
    createdAt: json["created_at"],
    totalSold: json["total_sold"],
    totalPurchased: json["total_purchased"],
    totalAmountSold: json["total_amount_sold"],
    totalAmountPurchased: json["total_amount_purchased"],
    totalReviews: json["total_reviews"],
    avgRating: json["avg_rating"],
    showFollowingFollowerList: json["show_following_follower_list"],
    acceptProfileChat: json["accept_profile_chat"],
    topupBalance: json["topup_balance"],
    currentPlanId: json["current_plan_id"],
    portfolioId: json["portfolio_id"],
    portfolios: json["portfolios"],
    about: json["about"],
    isPopular: json["is_popular"],
    phoneVerified: json["phone_verified"],
    phoneVerifiedAt: json["phone_verified_at"],
    currentCreditLimitId: json["current_credit_limit_id"],
    isEmailVerified: json["is_email_verified"],
    bnplEligible: json["bnpl_eligible"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "avatar": avatar,
    "user_type": userType,
    "plan_id": planId,
    "validity_at": validityAt,
    "first_name": firstName,
    "last_name": lastName,
    "country": country,
    "phone": phone,
    "username": username,
    "email": email,
    "gender": gender,
    "date_of_birth": dateOfBirth,
    "city": city,
    "zip_code": zipCode,
    "address": address,
    "balance": balance,
    "status": status,
    "close_reason": closeReason,
    "google2fa_secret": google2faSecret,
    "ref_id": refId,
    "kyc": kyc,
    "two_fa": twoFa,
    "deposit_status": depositStatus,
    "withdraw_status": withdrawStatus,
    "transfer_status": transferStatus,
    "otp_status": otpStatus,
    "referral_status": referralStatus,
    "otp": otp,
    "created_at": createdAt,
    "total_sold": totalSold,
    "total_purchased": totalPurchased,
    "total_amount_sold": totalAmountSold,
    "total_amount_purchased": totalAmountPurchased,
    "total_reviews": totalReviews,
    "avg_rating": avgRating,
    "show_following_follower_list": showFollowingFollowerList,
    "accept_profile_chat": acceptProfileChat,
    "topup_balance": topupBalance,
    "current_plan_id": currentPlanId,
    "portfolio_id": portfolioId,
    "portfolios": portfolios,
    "about": about,
    "is_popular": isPopular,
    "phone_verified": phoneVerified,
    "phone_verified_at": phoneVerifiedAt,
    "current_credit_limit_id": currentCreditLimitId,
    "is_email_verified": isEmailVerified,
    "bnpl_eligible": bnplEligible,
  };
}
