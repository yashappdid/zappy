import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../data/api/api_checker.dart';
import '../data/models/response/business_setting_model.dart';
import '../data/models/response/response_model.dart';
import '../data/repositories/basic_repo.dart';

enum BussinessSettingName {
  aboutUs,
  privacyPolicy,
  termsAndCondition,
  helpAndSupport,
}

class BasicController extends GetxController implements GetxService {
  final BasicRepo basicRepo;
  BasicController({required this.basicRepo});
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  //
  //--dashbord screen complete and ongoing order toggle
  bool isOnGoingOrder = true;
  void setIsComplete(bool order) {
    isOnGoingOrder = order;
    update();
  }

  //----get bussiness setting ----
  int? appVersion;
  String? androidAppLink;
  List<BussinessSetting> bussinessSettings = [];
  Future<ResponseModel> getBussinessSetting() async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await basicRepo.getBussinessSettingData();
      if (response.statusCode == 200 && response.body['success']) {
        log(response.bodyString.toString(), name: "getBussinessSettingData");
        bussinessSettings = (response.body['data'] as List<dynamic>)
            .map((response) => BussinessSetting.fromJson(response))
            .toList();
        responseModel = ResponseModel(true, 'success');
      } else {
        ApiChecker.checkApi(response);
        responseModel = ResponseModel(false, "${response.statusText}");
      }
    } catch (e) {
      log('---- ${e.toString()} ----', name: "ERROR AT getBussinessSetting()");
      responseModel = ResponseModel(false, "$e");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  String? getAppLinkAndAppVersion(String key) {
    if (bussinessSettings.isNotEmpty) {
      for (var element in bussinessSettings) {
        if (element.key == key) {
          return element.value;
        }
      }
    }
    return null;
  }

  //
  String getHtmlContent(BussinessSettingName name) {
    for (int i = 0; i < bussinessSettings.length; i++) {
      if (name == BussinessSettingName.privacyPolicy) {
        if (bussinessSettings[i].key == 'privacy_policy') {
          return bussinessSettings[i].value ?? 'NA';
        }
      } else if (name == BussinessSettingName.aboutUs) {
        if (bussinessSettings[i].key == 'about_us') {
          return bussinessSettings[i].value ?? 'NA';
        }
      } else if (name == BussinessSettingName.termsAndCondition) {
        if (bussinessSettings[i].key == 'terms_and_condition') {
          return bussinessSettings[i].value ?? 'NA';
        }
      } else if (name == BussinessSettingName.helpAndSupport) {
        if (bussinessSettings[i].key == 'contact_us') {
          return bussinessSettings[i].value ?? 'NA';
        }
      }
    }
    return 'NA';
  }

  String? getBusinessSettingValue(String key) {
    return bussinessSettings
        .firstWhere(
          (setting) => setting.key == key,
          orElse: () => BussinessSetting(),
        )
        .value;
  }

  // //-----------------duty on off-------------------
  // bool isDutyOn = false;
  // void setIsDutyOn(bool duty) {
  //   isDutyOn = duty;
  //   update();
  // }

  // Future<ResponseModel> toggleDutyOnOff() async {
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //   try {
  //     Response response = await basicRepo.toggleDutyOnOff(isDuty: isDutyOn);
  //     if (response.statusCode == 200 && response.body['success']) {
  //       log(response.bodyString.toString(), name: "toggleDutyOnOff");
  //       responseModel = ResponseModel(true, 'success');
  //     } else {
  //       ApiChecker.checkApi(response);
  //       responseModel = ResponseModel(false, "${response.statusText}");
  //     }
  //   } catch (e) {
  //     log('---- ${e.toString()} ----', name: "ERROR AT toggleDutyOnOff()");
  //     responseModel = ResponseModel(false, "$e");
  //   }
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }

  // //------------------get analytics data-----------------------
  // TodayInfoModel? todayInfoData;
  // Future<ResponseModel> getTodayInformation() async {
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //   try {
  //     Response response = await basicRepo.getTodayInformation();

  //     if (response.statusCode == 200 && response.body['success']) {
  //       log(response.bodyString.toString(), name: "getTodayInformation");
  //       todayInfoData = TodayInfoModel.fromJson(response.body);
  //       responseModel = ResponseModel(true, 'success');
  //     } else {
  //       ApiChecker.checkApi(response);
  //       responseModel = ResponseModel(false, "${response.statusText}");
  //     }
  //   } catch (e) {
  //     log('---- ${e.toString()} ----', name: "ERROR AT getTodayInformation()");
  //     responseModel = ResponseModel(false, "$e");
  //   }
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }

  //----------------------update location--------------------
  //

  // Future<ResponseModel> updateLocation(Map<String, dynamic> data) async {
  //   log("location$data");
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //   log("response.body.toString()${AppConstants.baseUrl}${AppConstants.loginUri}",
  //       name: "login");
  //   try {
  //     Response response = await basicRepo.updateLocation(data: data);
  //     if (response.statusCode == 200 && response.body['success']) {
  //       responseModel =
  //           ResponseModel(true, '${response.body['message']}', response.body);
  //     } else {
  //       responseModel = ResponseModel(false, response.statusText!);
  //     }
  //   } catch (e) {
  //     responseModel = ResponseModel(false, "CATCH");
  //     log('+++++++++++++++++++++++++++++++++++ ${e.toString()} +++++++++++++++++++++++++++++++++++++',
  //         name: "ERROR AT updateLocation()");
  //   }
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }
  //----for version update------------

  bool checkIsProductionModeOn() {
    final isIOS = Platform.isIOS;
    final mode = getAppLinkAndAppVersion('production_mode_ios_for_partner');
    if (isIOS && mode == '1') {
      return true;
    }
    return false;
  }

  ///---------version---------
  String buildNumber = '';
  String version = '';
  intializeAppBuildInfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    update();
  }
}
