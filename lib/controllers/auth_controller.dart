import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:zappy_rider/data/api/api_checker.dart';

import '../data/models/response/response_model.dart';
import '../data/models/response/user_model.dart';
import '../data/repositories/auth_repo.dart';
import '../services/constants.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;

  AuthController({required this.authRepo});
  bool _isLoading = false;
  bool _acceptTerms = true;
  UserModel? _userModel;
  UserModel? get userModel => _userModel;
  bool get isLoading => _isLoading;
  bool get acceptTerms => _acceptTerms;

  ///-------------Login-------------------
  TextEditingController numberController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  FocusNode get focusNode => _focusNode;
  void listenFocusNode() {
    _focusNode.requestFocus();
    numberController.addListener(() {
      if (numberController.text.length == 10) {
        _focusNode.unfocus();
      }
    });
  }

  void disposeController() {
    numberController.dispose();
    _focusNode.dispose();
  }

  Future<ResponseModel> login({required Map<String, dynamic> data}) async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    log("response.body.toString()${AppConstants.baseUrl}${AppConstants.loginUri}",
        name: "login");
    try {
      Response response = await authRepo.login(data: data);
      log("${{response.body}}");
      if (response.statusCode == 200 && response.body['success']) {
        responseModel =
            ResponseModel(true, '${response.body['message']}', response.body);
      } else {
        responseModel = ResponseModel(false, response.statusText!);
      }
    } catch (e) {
      responseModel = ResponseModel(false, "CATCH");
      log('++++++++++++++++++++++++++++++++++++++++++++ ${e.toString()} +++++++++++++++++++++++++++++++++++++++++++++',
          name: "ERROR AT login()");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  ///-------------OTP Verification------------------
  Future<ResponseModel> verifyOTP(Map<String, dynamic> data) async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await authRepo.otpVerification(data: data);
      if (response.statusCode == 200) {
        if (response.body['success'] == true &&
            response.body['otp_verified'] == true &&
            response.body['token'] != null) {
          setUserToken(id: response.body['token']);
          responseModel = ResponseModel(
              true, '${response.body['message']}', response.body['data']);
        } else {
          responseModel = ResponseModel(
              false, '${response.body['message']}', response.body);
        }
      } else {
        responseModel = ResponseModel(false, response.body['message']);
      }
    } catch (e) {
      responseModel = ResponseModel(false, "CATCH");
      log('++++++++++++++++++++++++++++++++++++++++++++ ${e.toString()} +++++++++++++++++++++++++++++++++++++++++++++',
          name: "ERROR AT verifyOTP()");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  ///---------------------get user profile-------------------------
  Future<ResponseModel> getUserProfileData() async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await authRepo.getUserData();
      if (response.statusCode == 200 && response.body['success']) {
        log(response.bodyString.toString(), name: "UserModel");
        _userModel =
            UserModel.fromJson(response.body['data'] as Map<String, dynamic>);

        responseModel = ResponseModel(true, 'success');
      } else {
        ApiChecker.checkApi(response);
        responseModel = ResponseModel(false, "${response.statusText}");
      }
    } catch (e) {
      log('---- ${e.toString()} ----', name: "ERROR AT getUserProfileData()");
      responseModel = ResponseModel(false, "$e");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  ///--------log out-----

  Future<ResponseModel> logOut() async {
    ResponseModel responseModel;
    _isLoading = true;
    update();
    try {
      Response response = await authRepo.getLogOut();
      if (response.statusCode == 200) {
        log(response.bodyString!, name: "logOut");

        update();
        responseModel = ResponseModel(true, 'success');
      } else {
        ApiChecker.checkApi(response);
        responseModel = ResponseModel(false, "${response.statusText}");
      }
    } catch (e) {
      log('---- ${e.toString()} ----', name: "ERROR AT logOut()");
      responseModel = ResponseModel(false, "$e");
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  ///------------------------others-------------------------------------
  void toggleTerms() {
    _acceptTerms = !_acceptTerms;
    update();
  }

  bool isLoggedIn() {
    return authRepo.isLoggedIn();
  }

  bool clearSharedData() {
    return authRepo.clearSharedData();
  }

  String getUserToken() {
    return authRepo.getUserToken();
  }

  void setUserToken({required String id}) async {
    await authRepo.saveUserToken(id);
    // getUserProfileData();
  }
}
