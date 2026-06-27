import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/use_case/auth/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final _resetPassword = Get.find<ResetPassword>();
  final _isLoading = Rx(false);

  bool get isLoading => _isLoading.value;

  String? password, confirmPassword;

  void resetPassword(String phone) async {
    if (password == null ||
        confirmPassword == null ||
        password!.length < 4 ||
        confirmPassword!.length < 4) {
      _handleFailure(CustomFailure('كلمة المرور ليست كافية'));
    } else if (password != confirmPassword) {
      _handleFailure(CustomFailure('كلمتا المرور ليسا متطابقان'));
    } else {
      _isLoading.value = true;

      (await _resetPassword(await ResetPasswordParams(phone, password!)))
          .fold(_handleFailure, (r) {
        if (r) {
          Get.offAllNamed(
            Routes.LOGIN,
          );
          Get.defaultDialog(
              title: 'تم تغيير كلمة المرور',
              middleText: 'تم تغيير كلمة المرور بنجاح سجل الدخول',
              textCancel: 'حسنا',
              onCancel: Get.back);
        } else {
          _handleFailure(
              CustomFailure('لم يتم تغيير كلمة المرور حاول مرة أخري'));
        }
      });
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
