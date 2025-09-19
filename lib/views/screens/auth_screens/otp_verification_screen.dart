import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:zappy_rider/controllers/auth_controller.dart';
import 'package:zappy_rider/controllers/otp_autofill_controller.dart';
import 'package:zappy_rider/main.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/custom_image.dart';
import 'package:zappy_rider/views/screens/auth_screens/signup_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/dashboard_screen.dart';

import 'components/resend_otp_widget.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  @override
  void initState() {
    super.initState();
    Timer.run(() {
      final otpCtrl = Get.find<OTPAutofillController>();
      otpCtrl.startResendOtpTimer();
    });
  }

  @override
  void dispose() {
    super.dispose();
    Timer.run(() {
      final otpCtrl = Get.find<OTPAutofillController>();
      otpCtrl.initCurrentCode();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: AppConstants.screenPadding,
            child: GetBuilder<OTPAutofillController>(builder: (otpCtrl) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Almost There!",
                    style: theme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 32,
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    textAlign: TextAlign.center,
                    "We’ve sent a OTP to your phone Number\n +91 ${Get.find<AuthController>().numberController.text}",
                    style: theme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 250,
                    child: PinFieldAutoFill(
                      keyboardType: Platform.isIOS
                          ? const TextInputType.numberWithOptions(
                              signed: true, decimal: true)
                          : TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      cursor: Cursor(
                        width: 2,
                        height: 20,
                        color: Colors.grey.shade200,
                        radius: Radius.circular(1),
                        enabled: true,
                      ),
                      currentCode: otpCtrl.currentCode,
                      decoration: BoxLooseDecoration(
                        strokeColorBuilder:
                            const FixedColorBuilder(Colors.grey),
                      ),
                      onCodeChanged: (code) async {
                        if (code == null) return;
                        otpCtrl.updateCurrentCode(code);
                        if (otpCtrl.currentCode.length == 4) {
                          FocusScope.of(context).unfocus();
                          verifyOtp();
                        }
                      },
                      codeLength: 4,
                    ),
                  ),
                  SizedBox(height: 30),
                  if (otpCtrl.isTextVisible)
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text:
                            'Please wait for ${otpCtrl.resendOtpTimer} seconds to resend the OTP',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(fontSize: 14),
                        children: [
                          TextSpan(
                            text: '\nResend OTP',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: otpCtrl.isResendOtpEnabled
                                      ? const Color(0xff09596F)
                                      : Colors.grey,
                                ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = otpCtrl.isResendOtpEnabled
                                  ? otpCtrl.startResendOtpTimer
                                  : null,
                          ),
                        ],
                      ),
                    ),
                  if (!otpCtrl.isTextVisible) ResendOtpWidget(),
                  SizedBox(height: 30),
                  GetBuilder<AuthController>(builder: (authCtrl) {
                    return CustomButton(
                      isLoading: authCtrl.isLoading,
                      onTap: () {
                        // verifyOtp();
                        Navigator.of(context)
                            .push(getCustomRoute(child: DashboardScreen()));
                      },
                      title: "Verify",
                      isImageButton: true,
                    );
                  })
                ],
              );
            }),
          ),
          Positioned(
            top: 80,
            right: 0,
            child: CustomImage(
              path: Assets.imagesLines,
              width: MediaQuery.of(context).size.width / 2,
            ),
          ),
          Positioned(
            top: 20,
            left: 10,
            child: SafeArea(
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  Icons.keyboard_arrow_left_outlined,
                  size: 34,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
  //--------------otp verify-------------------

  void verifyOtp() async {
    final authCtrl = Get.find<AuthController>();
    final otpCtrl = Get.find<OTPAutofillController>();
    Map<String, dynamic> data = {
      "phone": authCtrl.numberController.text.trim(),
      "otp": otpCtrl.currentCode,
      'device_id': 'Device-id', //await FirebaseMessaging.instance.getToken()
    };
    log("$data", name: 'LOGINDATA');
    if (otpCtrl.currentCode.isNotEmpty) {
      await authCtrl.verifyOTP(data).then((value) {
        if (value.isSuccess) {
          authCtrl.getUserProfileData();
          log(value.message);
          if (value.message == 'new') {
            Navigator.pushAndRemoveUntil(
              navigatorKey.currentContext!,
              getCustomRoute(child: const SignUpScreen()),
              (route) => false,
            );
            return;
          }
          if (value.message == 'old') {
            Navigator.of(navigatorKey.currentContext!).pushAndRemoveUntil(
                getCustomRoute(child: const DashboardScreen()),
                (route) => false);

            return;
          }
        } else {
          Fluttertoast.showToast(msg: value.message);
        }
      });
    } else {
      Fluttertoast.showToast(msg: 'Please Enter OTP!');
    }
  }
}
