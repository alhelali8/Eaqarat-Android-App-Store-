import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/use_case/auth/phone_verification.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {

  final _phoneVerification = Get.find<PhoneVerification>();
  final _reSendVerificationCode = Get.find<ReSendVerificationCode>();
  final _setUserLocally = Get.find<SetUserDataLocally>();

  final _isLoading = Rx(false);
  final _isCodeValid = Rx(true);
  final _isSendCodeAgainAvailable = Rx(false);

  bool get isLoading => _isLoading.value;

  bool get isCodeValid => _isCodeValid.value;

  bool get isSendCodeAgainAvailable => _isSendCodeAgainAvailable.value;

  String? smsCode;

  @override
  void onInit() {
    super.onInit();
    _setSendCodeAgainAvailable();
  }

  void verify(bool isForgetPassword,String phoneNumber) async {
    _isCodeValid.value = smsCode != null && smsCode!.length == 6;

    if (isCodeValid) {
      _isLoading.value = true;
      (await (_phoneVerification(
              PhoneVerificationParams(phone: phoneNumber, code: smsCode!))))
          .fold(_handleFailure, (r) async {
            if (isForgetPassword){
              Get.toNamed(Routes.RESET_PASSWORD, arguments: phoneNumber);
            }else {
              await _setUserLocally(r);
              Get.offAllNamed(Routes.HOME);
            }
      });
    }
  }

  void _setSendCodeAgainAvailable() {
    Future.delayed(Duration(minutes: 1))
        .then((value) => _isSendCodeAgainAvailable.value = true);
  }

  void resendCode(String phoneNumber) async {
    _setSendCodeAgainAvailable();
    _isLoading.value = true;

    (await _reSendVerificationCode(phoneNumber)).fold(_handleFailure, (r) {
      if (r) {
        Get.snackbar('تم بنجاح', 'تم بنجاح ارسال الرمز',
            duration: Duration(seconds: 30),
            snackPosition: SnackPosition.BOTTOM);
      }
    });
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
