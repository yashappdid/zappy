import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

String getStringFromList(List<dynamic>? data) {
  String str = data.toString();
  return data.toString().substring(1, str.length - 1);
}

class AppConstants {
  static bool isProduction = false;
  String get getBaseUrl => baseUrl;

  set setBaseUrl(String url) => baseUrl = url;
  static const String liveUrl = 'https://admin.app.in/';
  static const String localUrl = 'http://192.168.1.17:8009/';
  static String baseUrl = (kReleaseMode || isProduction) ? liveUrl : localUrl;

  static String appName = 'App Name';
  static const String agoraAppId = 'c87b710048c049f59570bd1895b7e561';

  // Auth
  static const String loginUri = 'api/v1/delivery-boys/auth/otp/send';
  static const String otpVerifyUri = 'api/v1/delivery-boys/auth/otp/verify';
  static const String profileUri = 'api/v1/delivery-boys/auth/profile';
  static const String logOutUri = 'api/v1/delivery-boys/auth/logout';
  static const String updateProfileUri = 'api/vendor/v1/auth/update';
  static const String registerUri = 'api/vendor/v1/auth/register';
  //dashboard
  static const String tripCountUri = 'api/v1/delivery-boys/dashboard';
  static const String sixResturantListUri =
      'api/v1/delivery-boys/dashboard/six-restaurants';

  //-----basic
  static const String businessSettingUri = 'api/v1/basic/settings';

  // Shared Key
  static const String token = 'user_app_token';
  static const String userId = 'user_app_id';
  static const String razorpayKey = 'razorpay_key';
  static const String recentOrders = 'recent_orders';
  static const String isUser = 'is_user';

  static const double horizontalPadding = 16;
  static const double verticalPadding = 12;
  static const EdgeInsets screenPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 14);

  static Widget appBar = Container(
    height: double.infinity,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          Color(0xffFDD228),
          Color(0xFFF5F0EB),
          Color(0xFFFFFFFF),
        ],
      ),
    ),
  );
}
