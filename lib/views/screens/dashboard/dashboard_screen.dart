import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zappy_rider/views/screens/dashboard/home_screen/home_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/pickup_points/pick_up_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/reports_screens/reports_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/trip_screen.dart';
import '../../../controllers/dashboard_controller.dart';
import '../../../generated/assets.dart';
import '../../../services/theme.dart';
import 'components/bottom_navigation_item_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final controller = Get.find<DashBoardController>();
        if (didPop) return;
        if (controller.dashPage != 0) {
          controller.dashPage = 0;
        } else {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: GetBuilder<DashBoardController>(
          builder: (DashBoardController controller) {
            return [
              HomeScreen(),
              PickUpScreen(),
              TripScreen(),
              ReportsScreen(),
            ][controller.dashPage];
          },
        ),
        bottomNavigationBar: GetBuilder<DashBoardController>(
          builder: (DashBoardController controller) {
            return SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: backgroundLight,
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BottomNavigationItemWidget(
                      onTap: () {
                        controller.dashPage = 0;
                      },
                      title: 'Home',
                      icon: Assets.svgsHome,
                      isActive: controller.dashPage == 0 ? true : false,
                    ),
                    BottomNavigationItemWidget(
                      onTap: () {
                        controller.dashPage = 1;
                      },
                      title: 'Pick-up Points',
                      icon: Assets.svgsPickuppoint,
                      isActive: controller.dashPage == 1 ? true : false,
                    ),
                    BottomNavigationItemWidget(
                      onTap: () {
                        controller.dashPage = 2;
                      },
                      title: 'Trips',
                      icon: Assets.svgsTrips,
                      isActive: controller.dashPage == 2 ? true : false,
                    ),
                    BottomNavigationItemWidget(
                      onTap: () {
                        controller.dashPage = 3;
                      },
                      title: 'Reports',
                      icon: Assets.svgsReport,
                      isActive: controller.dashPage == 3 ? true : false,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

///
