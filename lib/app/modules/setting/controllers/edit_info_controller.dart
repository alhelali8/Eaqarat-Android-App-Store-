import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/use_case/account/edit_account.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditInfoController extends GetxController {
  final _getAccount = Get.find<GetAccount>();
  final _setAccount = Get.find<EditAccount>();

  final _getUserDataLocally = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(true);
  final _account = Rxn<Account>();
  final _image = Rxn<String>();

  bool get isLoading => _isLoading.value;

  Account? get account => _account.value;

  String? get image => _image.value;

  String? name, facilityName, realEstateAdvertiserNumber;

  @override
  void onInit() {
    super.onInit();
    getAccount();
  }

  void getAccount() async {
    final userInfo = _getUserDataLocally(NoParams());

    if (userInfo != null) {
      if (!isLoading) _isLoading.value = true;
      (await _getAccount(GetAccountParams(
        token: userInfo.token,
      )))
          .fold(_handleFailure, _account);
      _isLoading.value = false;
    }
  }

  void setAccount() async {
    final useData = _getUserDataLocally(NoParams());
    if (useData != null) {
      _isLoading.value = true;
      (await _setAccount(EditAccountParams(
              token: useData.token,
              name: name ?? account!.name,
              realEstateAdvertiserNumber: realEstateAdvertiserNumber ??
                  account!.realEstateAdvertiserNumber,
              facilityName: facilityName ?? account!.facilityName,
              image: image)))
          .fold(_handleFailure, (r) {
        if (r) {
          getAccount();
          Get.defaultDialog(
            title: 'نجاح!',
            middleText: 'تم بنجاح تعديل البيانات',
            textConfirm: 'حسنا',
            onConfirm: Get.back,
            confirmTextColor: Colors.white,
          );
        } else {
          _handleFailure(null);
        }
      });
    }
  }

  void setImage(String image) => _image.value = image;

  void _handleFailure(Failure? failure) {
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
