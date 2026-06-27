import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordController extends GetxController {
  final _reSendVerificationCode = Get.find<ReSendVerificationCode>();
  final _isLoading = Rx(false);

  bool get isLoading => _isLoading.value;

  String? phone;

  void forgetPassword() async {
    if (phone == null || phone!.length < 7) {
      _handleFailure(CustomFailure('رقم الهاتف ليس كافيا'));
    } else {
      _isLoading.value = true;
      (await _reSendVerificationCode(phone!)).fold(_handleFailure, (r) {
        if (r) {
          Get.toNamed(Routes.OTP,
              arguments: {'phone': phone, 'forgetPassword': true});
        } else {
          _handleFailure(
              CustomFailure('لم يتم ارسال رسالة تأكد من الرقم وحاول مرة أخري'));
        }
      });
      _isLoading.value = false;
    }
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
