import 'dart:developer';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:page_transition/page_transition.dart';
import 'package:zappy_rider/controllers/auth_controller.dart';
import 'package:zappy_rider/generated/assets.dart';
import 'package:zappy_rider/main.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/extensions.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/screens/auth_screens/otp_verification_screen.dart';

import '../../../controllers/basic_controller.dart';
import '../../../controllers/otp_autofill_controller.dart';
import '../../../services/route_helper.dart';
import '../../base/custom_widget.dart/custom_html_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    final authCtrl = Get.find<AuthController>();
    authCtrl.listenFocusNode();
  }

  @override
  void dispose() {
    super.dispose();
    final authCtrl = Get.find<AuthController>();
    authCtrl.disposeController();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.imagesLoginbg),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: AppConstants.screenPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome",
                      style: theme.bodyLarge?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 40,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                "Enter Your Mobile Number to Get Started with\n",
                            style: theme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: "Zappy Rider App",
                            style: theme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      focusNode: Get.find<AuthController>().focusNode,
                      controller: Get.find<AuthController>().numberController,
                      keyboardType: Platform.isIOS
                          ? const TextInputType.numberWithOptions(
                              signed: true, decimal: true)
                          : TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter Your Mobile Number",
                        hintStyle: theme.bodyMedium?.copyWith(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                        labelText: "Mobile Number",
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      validator: (val) {
                        if (val.isNotValid) {
                          return 'Enter Mobile Number';
                        } else if (val?.length != 10) {
                          return 'Enter 10 Digit Mobile Number';
                        }
                        return null;
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                    ),
                    SizedBox(height: 20),
                    GetBuilder<AuthController>(builder: (authCtrl) {
                      return CustomButton(
                        isLoading: authCtrl.isLoading,
                        onTap: () async {
                          Map<String, dynamic> data = {
                            'phone': authCtrl.numberController.text,
                            'app_signature':
                                await Get.find<OTPAutofillController>()
                                    .getAppSignature(),
                          };
                          log('$data');
                          if (_formKey.currentState!.validate()) {
                            authCtrl.login(data: data).then((value) {
                              if (value.isSuccess) {
                                Navigator.push(
                                  navigatorKey.currentContext!,
                                  getCustomRoute(
                                    child: const OtpVerificationScreen(),
                                    type: PageTransitionType.rightToLeft,
                                  ),
                                );
                              } else {
                                Fluttertoast.showToast(msg: value.message);
                              }
                            });
                          }
                        },
                        title: "Send OTP",
                        isImageButton: true,
                      );
                    }),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Text.rich(
          textAlign: TextAlign.center,
          TextSpan(
            children: [
              TextSpan(
                text:
                    "By providing my phone number, I hereby consent to and acknowledge\n",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "the ",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Terms & Conditions",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: primaryColor,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.of(context).push(
                      getCustomRoute(
                        child: const CustomHtmlScreen(
                          title: 'Terms and Conditions',
                          bussinessSettingName:
                              BussinessSettingName.termsAndCondition,
                        ),
                      ),
                    );
                  },
              ),
              TextSpan(
                text: " and",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: " Privacy Policy ",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: primaryColor,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.of(context).push(
                      getCustomRoute(
                        child: const CustomHtmlScreen(
                          title: 'Privacy Policy',
                          bussinessSettingName:
                              BussinessSettingName.privacyPolicy,
                        ),
                      ),
                    );
                  },
              ),
              TextSpan(
                text: "governing the use of the\n Mobile App.",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
