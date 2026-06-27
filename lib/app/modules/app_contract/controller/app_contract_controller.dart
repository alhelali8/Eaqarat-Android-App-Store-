import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/get_owners_contracts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppContractController extends GetxController {

  final _getMyContractWithApp = Get.find<GetMyContractWithApp>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(true);

  String? pdfUrl;

  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    getMyContractWithApp();
  }

  void getMyContractWithApp() async {
    final userData = _getUserData(NoParams());

    if (userData != null) {
      if (!isLoading) _isLoading.value = true;
      (await _getMyContractWithApp(userData.token)).fold(_handleFailure, (v) {
        pdfUrl = v;
      });
    }
    if (isLoading) _isLoading.value = false;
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
