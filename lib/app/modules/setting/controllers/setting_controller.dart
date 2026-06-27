import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/app_info.dart';
import 'package:eaqarat/domain/use_case/account/get_app_info.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  final _getAppInfo = Get.find<GetAppInfo>();
  final _getUserData = Get.find<GetUserDataLocally>();
  final _setUserData = Get.find<SetUserDataLocally>();

  final _isLoading = Rx(true);
  final _appInfo = Rxn<AppInfo>();

  bool get isLoading => _isLoading.value;

  AppInfo? get appInfo => _appInfo.value;

  bool get isLoggedIn => _getUserData(NoParams()) != null;

  @override
  void onInit() {
    super.onInit();
    getAppInf();
  }

  void getAppInf() async {
    if (!isLoading) _isLoading.value = true;
    (await _getAppInfo(NoParams())).fold(_handleFailure, _appInfo);
    _isLoading.value = false;
  }

  void logout() async {
    await _setUserData(null);
    Get.offAllNamed(Routes.HOME);
  }

  void _handleFailure(Failure failure) {
    if (_isLoading.value) _isLoading.value = false;

    Get.snackbar(
      'خطأ',
      failure is CustomFailure ? failure.message : 'خطأ غير معروف',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: Duration(seconds: 30),
      snackPosition: SnackPosition.TOP,
    );
  }
}
