import 'package:flutter/material.dart';
import 'package:zappy_rider/generated/assets.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/screens/auth_screens/opt_verification_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                  ),
                  SizedBox(height: 20),
                  CustomButton(
                    onTap: () {
                      Navigator.of(context)
                          .push(getCustomRoute(child: OptVerificationScreen()));
                    },
                    title: "Send OTP",
                    isImageButton: true,
                  ),
                ],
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
                text: " privacy Policy ",
                style: theme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: primaryColor,
                ),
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
