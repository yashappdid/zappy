import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:zappy_rider/generated/assets.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/custom_image.dart';
import 'package:zappy_rider/views/screens/dashboard/dashboard_screen.dart';

class OptVerificationScreen extends StatelessWidget {
  const OptVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: AppConstants.screenPadding,
            child: Column(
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
                  "We’ve sent a OTP to your phone Number\n +91 8876543210 . Type it in to proceed",
                  style: theme.bodyLarge?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 30),
                Pinput(
                  defaultPinTheme: PinTheme(
                    width: 60,
                    height: 60,
                    textStyle: theme.bodyMedium?.copyWith(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xff646464),
                        width: .5,
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  enableInteractiveSelection: true,
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  length: 4,
                  separatorBuilder: (index) => const SizedBox(width: 8),
                  cursor: Center(
                    child: Container(
                      width: 1,
                      height: 22,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Didn’t receive it?",
                        style: theme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: " Resend OTP",
                        style: theme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: primaryColor,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 30),
                CustomButton(
                  onTap: () {
                    Navigator.of(context)
                        .push(getCustomRoute(child: DashboardScreen()));
                  },
                  title: "Verify",
                  isImageButton: true,
                )
              ],
            ),
          ),
          Positioned(
            top: 80,
            right: 0,
            child: CustomImage(
              path: Assets.imagesLines,
              width: MediaQuery.of(context).size.width / 2,
            ),
          )
        ],
      ),
    );
  }
}
