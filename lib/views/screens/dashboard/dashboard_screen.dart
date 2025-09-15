import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:zappy_rider/views/screens/dashboard/home_screen/home_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/pickup_points/pick_up_screen.dart';
import '../../../controllers/dashboard_controller.dart';
import '../../../generated/assets.dart';
import '../../../services/theme.dart';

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
class BottomNavigationItemWidget extends StatelessWidget {
  const BottomNavigationItemWidget({
    super.key,
    required this.title,
    required this.icon,
    this.isActive = false,
    this.onTap,
  });

  final String title;
  final String icon;
  final bool isActive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SvgPicture.asset(
              icon,
              width: icon.contains('logout') ? 20 : 24,
              height: icon.contains('logout') ? 20 : 24,
              colorFilter: ColorFilter.mode(
                  isActive ? Color(0xff2563EB) : Color(0xff828181),
                  BlendMode.srcIn),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color:
                        isActive ? Color(0xff2563EB) : const Color(0xff828181),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
