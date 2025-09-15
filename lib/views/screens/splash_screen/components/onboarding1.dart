import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/custom_image.dart';
import 'package:zappy_rider/views/screens/auth_screens/login_screen.dart';

class Onboarding1 extends StatefulWidget {
  const Onboarding1({super.key});

  @override
  State<Onboarding1> createState() => _Onboarding1State();
}

class _Onboarding1State extends State<Onboarding1> {
  PageController pageController = PageController();
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: PageView.builder(
          // physics: NeverScrollableScrollPhysics(),
          controller: pageController,
          onPageChanged: (int page) {
            setState(() {
              currentPage = page;
            });
          },
          itemCount: intros.length,
          itemBuilder: (context, index) {
            return Container(
              padding: AppConstants.screenPadding,
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                  image: DecorationImage(
                image: AssetImage(intros[index].image),
                fit: BoxFit.cover,
              )),
              child: Column(
                children: [
                  SizedBox(height: 40),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(getCustomRoute(
                        child: LoginScreen(),
                        animate: true,
                        type: PageTransitionType.rightToLeft,
                      ));
                    },
                    child: Align(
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
                  ),
                  SizedBox(height: 60),
                  Text(
                    intros[index].title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: textPrimary,
                          fontWeight: FontWeight.w900,
                          fontSize: 25,
                        ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    textAlign: TextAlign.center,
                    intros[index].desc,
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
                  // SizedBox(height: 80),
                  // SizedBox(height: 50),
                ],
              ),
            );
          }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              isImageButton: true,
              onTap: () {
                if (currentPage == intros.length - 1) {
                  Navigator.of(context).push(
                    getCustomRoute(
                      child: LoginScreen(),
                      animate: true,
                      type: PageTransitionType.rightToLeft,
                    ),
                  );
                } else {
                  pageController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              title: 'Next',
            ),
          ],
        ),
      ),
    );
  }
}

class Intro {
  final String title;
  final String desc;
  final String image;

  Intro({required this.title, required this.desc, required this.image});
}

List<Intro> intros = [
  Intro(
    title: "Accept Orders Easily",
    desc:
        "Get instant order notifications and accept deliveries with just one tap. Stay connected with nearby restaurants effortlessly.",
    image: Assets.imagesOnboarding1,
  ),
  Intro(
    title: "Fast & Reliable Deliveries",
    desc:
        "Navigate with accurate maps and deliver food on time. Happy customers mean more earnings for you",
    image: Assets.imagesOnboarding2,
  ),
  Intro(
    title: "Earn More, Grow More",
    desc:
        "Complete more deliveries, unlock incentives, and maximize your income while working on your own schedule.",
    image: Assets.imagesOnboarding3,
  ),
];
