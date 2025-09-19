import 'dart:convert';
import 'dart:developer';

import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:zappy_rider/data/models/response/trip_model.dart';
import 'package:zappy_rider/data/repositories/dashboard_repo.dart';

import '../data/api/api_checker.dart';
import '../data/models/response/response_model.dart';

class DashBoardController extends GetxController implements GetxService {
  final DashboardRepo dashboardRepo;
  DashBoardController({required this.dashboardRepo});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ///
  int _dashPage = 0;
  int get dashPage => _dashPage;
  set dashPage(int page) {
    _dashPage = page;
    update();
  }

  ///-------------------------trip
  TripModel? tripModel;
  Future<ResponseModel> getTripCount() async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await dashboardRepo.getTripCount();
      if (response.statusCode == 200) {
        log(response.bodyString!, name: "getTripCount");
        tripModel = tripModelFromJson(jsonEncode(response.body['data']));
        update();
        responseModel = ResponseModel(true, 'success');
      } else {
        ApiChecker.checkApi(response);
        responseModel = ResponseModel(false, "${response.statusText}");
      }
    } catch (e) {
      log('---- ${e.toString()} ----', name: "ERROR AT getTripCount()");
      responseModel = ResponseModel(false, "$e");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  ///-------------------------six resturant
  Future<ResponseModel> getSixResturantList() async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await dashboardRepo.getSixRestaurantList();
      if (response.statusCode == 200) {
        log(response.bodyString!, name: "getSixResturantList");
        update();
        responseModel = ResponseModel(true, 'success');
      } else {
        ApiChecker.checkApi(response);
        responseModel = ResponseModel(false, "${response.statusText}");
      }
    } catch (e) {
      log('---- ${e.toString()} ----', name: "ERROR AT getSixResturantList()");
      responseModel = ResponseModel(false, "$e");
    }
    _isLoading = false;
    update();
    return responseModel;
  }
}
