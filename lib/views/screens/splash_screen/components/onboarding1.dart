import 'package:flutter/material.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/custom_image.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
          image: AssetImage(Assets.imagesOnboarding),
          fit: BoxFit.cover,
        )),
        child: SingleChildScrollView(
          padding: AppConstants.screenPadding,
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Skip",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: primaryColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          decoration: TextDecoration.underline,
                          decorationColor: primaryColor,
                          decorationThickness: 2,
                        ),
                  ),
                ),
                SizedBox(height: 60),
                Text(
                  "Accept Orders Easily",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: textPrimary,
                        fontWeight: FontWeight.w900,
                        fontSize: 25,
                      ),
                ),
                SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.center,
                  "Get instant order notifications and\n accept deliveries with just one tap.\n Stay connected with nearby\n   restaurants effortlessly.",
                  style: theme.bodyMedium?.copyWith(
                    color: textSecondary,
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 190,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: primaryColor,
                      width: 2,
                    ),
                  ),
                ),
                SizedBox(height: 80),
                CustomImage(
                  path: Assets.imagesAcceptorder,
                  height: MediaQuery.of(context).size.height * .39,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomButton(
            color: Colors.black12,
            onTap: () {},
            child: Text("Next"),
          )
        ],
      ),
    );
  }
}
