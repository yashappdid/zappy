import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:page_transition/page_transition.dart';
import 'package:slider_button/slider_button.dart';
import 'package:zappy_rider/controllers/dashboard_controller.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/custom_image.dart';
import 'package:zappy_rider/views/screens/dashboard/home_screen/components/pickup_items.dart';
import 'package:zappy_rider/views/screens/drawer_screens/drawer_screens.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Timer.run(() async {
      final dashCtrl = Get.find<DashBoardController>();
      await dashCtrl.getTripCount();
      await dashCtrl.getSixResturantList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        flexibleSpace: AppConstants.appBar,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              getCustomRoute(
                child: DrawerScreens(),
                type: PageTransitionType.leftToRight,
              ),
            );
          },
          child: CustomImage(path: Assets.imagesDrawer),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                          children: [
                            TextSpan(
                              text: 'Hello, ',
                              style: TextStyle(color: primaryColor),
                            ),
                            TextSpan(text: 'Rakesh'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Good morning',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black54,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            GetBuilder<DashBoardController>(builder: (dashCtrl) {
              return Row(
                children: [
                  Expanded(
                    child: StatCardPrimary(
                      title: 'Total Trips',
                      value: '${dashCtrl.tripModel?.todayTrips ?? '0'}',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatCardSecondary(
                      title: 'Ongoing Trips',
                      value: '${dashCtrl.tripModel?.ongoingTrips ?? '0'}',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatCardSecondary(
                      title: 'Closed Trips',
                      value: '${dashCtrl.tripModel?.closedTrips ?? '0'}',
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [
                    Color(0xff838BA1),
                    Color(0xff30333B),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    height: 47,
                    width: 47,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Assets.imagesSquare),
                      ),
                    ),
                    child: Icon(Icons.map_outlined, color: Colors.white),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Travel Distance",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Color(0xffC8C8C8),
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                      ),
                      Text(
                        "18.4 Km",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                      )
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "Pick-Up Points",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                ),
                Spacer(),
                Text(
                  "View More",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                      ),
                ),
              ],
            ),
            SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              itemCount: 6,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
                mainAxisExtent: 130,
              ),
              itemBuilder: (context, index) {
                return PickupItem();
              },
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff4BD00D),
              Color(0xff266A07),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: SliderButton(
          height: 50,
          buttonSize: 40,
          shimmer: true,
          vibrationFlag: true,
          backgroundColor: Colors.transparent,
          width: MediaQuery.of(context).size.width,
          action: () async {
            return false;
          },
          label: Center(
            child: Text(
              "Slide to Punch In",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 17,
              ),
            ),
          ),
          icon: Icon(
            Icons.arrow_forward_ios_outlined,
            size: 18.0,
            color: Color(0xff07AA24),
          ),
          boxShadow: BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 4,
          ),
        ),
      ),
    );
  }
}

class StatCardPrimary extends StatelessWidget {
  final String title;
  final String value;
  const StatCardPrimary({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0xff8F8F8F).withValues(alpha: .38),
            blurRadius: 4,
            spreadRadius: 0,
            offset: Offset(0, 1),
          )
        ],
        color: primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
          ),
        ],
      ),
    );
  }
}

class StatCardSecondary extends StatelessWidget {
  final String title;
  final String value;
  const StatCardSecondary({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE6E6E6)),
        boxShadow: [
          BoxShadow(
            color: Color(0xff8F8F8F).withValues(alpha: .38),
            blurRadius: 4,
            spreadRadius: 0,
            offset: Offset(0, 1),
          )
        ],
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          Center(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
