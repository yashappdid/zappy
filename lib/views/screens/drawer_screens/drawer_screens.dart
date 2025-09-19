import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zappy_rider/controllers/auth_controller.dart';
import 'package:zappy_rider/services/extensions.dart';

import '../../../controllers/basic_controller.dart';
import '../../../generated/assets.dart';
import '../../../services/route_helper.dart';
import '../../base/custom_widget.dart/custom_html_screen.dart';
import '../../base/dialogs/delete_account_dialog.dart';
import '../../base/dialogs/logout_dialog.dart';
import 'components/drawer_item_widget.dart';

class DrawerScreens extends StatefulWidget {
  const DrawerScreens({super.key});

  @override
  State<DrawerScreens> createState() => _DrawerScreensState();
}

class _DrawerScreensState extends State<DrawerScreens> {
  @override
  void initState() {
    super.initState();
    Timer.run(() {
      Get.find<BasicController>().intializeAppBuildInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: size.height * .25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFFE372),
                    Color(0xFFFFCC00),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Positioned(
              child: SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        Icons.keyboard_arrow_left_outlined,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'My Account',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                    ),
                    SizedBox(width: 50),
                    Spacer(),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: size.height * .2,
              child: GetBuilder<AuthController>(builder: (authCtrl) {
                return Column(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Color(0xFF2563EB),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          (authCtrl.userModel!.name ?? 'NA')[0].toUpperCase(),
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                        ),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      (authCtrl.userModel!.name ?? 'NA').capitalizeFirstOfEach,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                    ),
                    Text(
                      '+91 ${(authCtrl.userModel!.phone ?? 'NA')}',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontSize: 12,
                          ),
                    )
                  ],
                );
              }),
            ),
            Positioned(
              top: size.height * .36,
              left: 0,
              right: 0,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerItemWidget(
                      title: 'Basic Info',
                      svgIcons: Assets.svgsTeenyiconsIdSolid,
                      onTap: () {},
                    ),
                    SizedBox(height: 16),
                    DrawerItemWidget(
                      title: 'About Us',
                      svgIcons: Assets.svgsIxAboutFilled,
                      onTap: () {
                        Navigator.of(context).push(
                          getCustomRoute(
                            child: const CustomHtmlScreen(
                              title: 'About Us',
                              bussinessSettingName:
                                  BussinessSettingName.aboutUs,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    DrawerItemWidget(
                      title: 'Privacy Policy',
                      svgIcons: Assets.svgsIcSharpPrivacyTip,
                      onTap: () {
                        Navigator.of(context).push(
                          getCustomRoute(
                            child: const CustomHtmlScreen(
                              title: 'Privacy Policy',
                              bussinessSettingName:
                                  BussinessSettingName.aboutUs,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    DrawerItemWidget(
                      title: 'Terms & Conditions',
                      svgIcons: Assets.svgsMingcuteNotificationFill,
                      onTap: () {
                        Navigator.of(context).push(
                          getCustomRoute(
                            child: const CustomHtmlScreen(
                              title: 'Terms & Conditions',
                              bussinessSettingName:
                                  BussinessSettingName.aboutUs,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    DrawerItemWidget(
                      title: 'Help & Support',
                      svgIcons: Assets.svgsIcSharpContactSupport,
                      onTap: () {
                        Navigator.of(context).push(
                          getCustomRoute(
                            child: const CustomHtmlScreen(
                              title: 'Help & Support',
                              bussinessSettingName:
                                  BussinessSettingName.aboutUs,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    DrawerItemWidget(
                      onTap: () {
                        showDialog(
                          barrierDismissible: false,
                          context: context,
                          builder: (context) {
                            return LogoutDialog();
                          },
                        );
                      },
                      title: 'Logout',
                      svgIcons: Assets.svgsMajesticonsLogout,
                    ),
                    SizedBox(height: 16),
                    if (Platform.isIOS)
                      DrawerItemWidget(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return const DeleteAccountDialog();
                            },
                          );
                        },
                        title: 'Delete Account',
                        svgIcons: Assets.svgsMajesticonsLogout,
                        icons: Icons.delete,
                      ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: GetBuilder<BasicController>(builder: (basicCtrl) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                      "Version: ${basicCtrl.version}+${basicCtrl.buildNumber}"),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
