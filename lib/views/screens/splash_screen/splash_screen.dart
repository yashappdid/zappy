import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:zappy_rider/controllers/auth_controller.dart';
import 'package:zappy_rider/controllers/basic_controller.dart';
import 'package:zappy_rider/main.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/views/screens/dashboard/dashboard_screen.dart';
import '../../base/custom_widget.dart/custom_image.dart';
import 'components/onboarding1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer.run(() {
      initMethod();
    });

//    Get.find<BasicController>().fetchSettings().then((value) async {
//       if (value.isSuccess) {
    // PackageInfo info = await PackageInfo.fromPlatform();
    // log(info.buildNumber, name: 'Build Number');
    // log(info.version, name: 'Version');

//         if ((Platform.isIOS ? Get.find<BasicController>().settings?.iosAppVersion : Get.find<BasicController>().settings?.appVersion).toInt > info.buildNumber.toInt) {
//           if (!mounted) return;
//           await showUpdateDialogue(
//             context: context,
//             skip: (Platform.isAndroid
//                 ? (Get.find<BasicController>().settings?.forceUpdate != 'on')
//                 : (Get.find<BasicController>().settings?.iosForceUpdate != 'on')),
//           );
//         } else if ((Platform.isAndroid ? Get.find<BasicController>().settings?.maintenanceMode : Get.find<BasicController>().settings?.iosMaintenanceMode) == 'on') {
//           if (!mounted) return;
//           await showMaintenanceDialog(
//             context: context,
//           );
//         }

//         // Without Login Explore
//         Timer(const Duration(seconds: 2), () {
//           if (Get.find<AuthController>().isLoggedIn()) Get.find<AuthController>().getUserProfileData();
//           if (Get.find<SharedPreferences>().getBool(AppConstants.isFirstVisit) ?? true) {
//             Navigator.pushReplacement(
//               context,
//               getCustomRoute(
//                 child: const IntroScreen(),
//               ),
//             );
//           } else {
//             Navigator.pushReplacement(
//               context,
//               getCustomRoute(
//                 child: const DashboardScreen(),
//               ),
//             );
//           }
//         });

//       } else {
//         showCustomToast(msg: value.data?.toString() ?? 'Something Went Wrong');
//       }
//     });

    // Timer.run(() {
    //   Future.delayed(const Duration(seconds: 2), () async {
    //     await Navigator.pushReplacement(
    //       context,
    //       getCustomRoute(
    //         child: Onboarding1(),
    //       ),
    //     );
    //   });
    //   /*if (Get.find<AuthController>().isLoggedIn()) {
    //     Get.find<AuthController>().getUserProfileData().then((value) {
    //       Future.delayed(const Duration(seconds: 2), () {
    //         if (Get.find<AuthController>().checkUserData()) {
    //           Navigator.pushReplacement(
    //             context,
    //             getMaterialRoute(
    //               child: const Dashboard(),
    //             ),
    //           );
    //         } else {
    //           Navigator.pushReplacement(
    //             context,
    //             getMaterialRoute(
    //               child: const SignupScreen(),
    //             ),
    //           );
    //         }
    //       });
    //     });
    //   } else {
    //     Navigator.pushReplacement(
    //       context,
    //       getMaterialRoute(
    //         child: const LoginScreen(),
    //       ),
    //     );
    //   }*/
    // });
  }

  void initMethod() async {
    final authCtrl = Get.find<AuthController>();
    final basicCtrl = Get.find<BasicController>();

    final bussinessSetting = await basicCtrl.getBussinessSetting();
    if (bussinessSetting.isSuccess) {
      PackageInfo info = await PackageInfo.fromPlatform();
      log(info.buildNumber, name: 'Build Number');
      log(info.version, name: 'Version');
    }
    if (authCtrl.isLoggedIn()) {
      authCtrl.getUserProfileData();
      Navigator.pushReplacement(navigatorKey.currentContext!,
          getCustomRoute(child: DashboardScreen()));
    } else {
      Navigator.pushReplacement(
        navigatorKey.currentContext!,
        getCustomRoute(child: Onboarding1()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        width: size.width,
        height: size.height,
        child: CustomImage(
          path: Assets.imagesAppLogo,
          height: size.height * .3,
          width: size.height * .3,
        ),
      ),
    );
  }
}
