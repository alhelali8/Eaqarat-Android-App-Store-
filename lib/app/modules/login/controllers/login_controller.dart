import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/use_case/auth/login.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:eaqarat/domain/use_case/auth/set_login_skipped.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final _login = Get.find<Login>();
  final _setUserDataLocally = Get.find<SetUserDataLocally>();
  final _reSendVerificationCode = Get.find<ReSendVerificationCode>();
  final _setLoginSkipped = Get.find<SetLoginSkipped>();

  final _isLoading = Rx(false);
  final _isPhoneValid = Rx(true);
  final _isPasswordValid = Rx(true);

  bool get isLoading => _isLoading.value;

  bool get isPhoneValid => _isPhoneValid.value;

  bool get isPasswordValid => _isPasswordValid.value;

  String? phone, password;

  void login() async {
    _isPasswordValid.value = password != null && password!.length > 7;

    _isPhoneValid.value = phone != null && phone!.isPhoneNumber;

    if (isPhoneValid && isPasswordValid) {
      _isLoading.value = true;
      (await _login(LoginParams(phone!, password!))).fold(_handleFailure,
          (r) async {
        await _setUserDataLocally(r);
        Get.offAllNamed(Routes.HOME);
      });
      _isLoading.value = false;
    }
  }

  void skipLogin() async {
    await _setLoginSkipped(true);
    Get.offAllNamed(Routes.HOME);
  }

  void _handleFailure(Failure failure) {
    if (_isLoading.value) _isLoading.value = false;

    if (failure is CustomFailure && failure.message == 'messages.verify_type') {
      _reSendVerificationCode(phone!);
      Get.toNamed(Routes.OTP,
          arguments: {'phone': phone, 'forgetPassword': false});
    } else {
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
}
