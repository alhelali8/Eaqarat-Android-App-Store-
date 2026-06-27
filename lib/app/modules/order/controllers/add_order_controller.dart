import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/order/add_order.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddOrderController extends GetxController {
  final _addOrder = Get.find<AddOrder>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(false);
  final phoneController = TextEditingController();
  final textController = TextEditingController();

  bool get isLoading => _isLoading.value;

  void addOrder() async {
    String? errorMessage;

    if (phoneController.text.isEmpty) {
      errorMessage = 'من فضلك قم بكتابة رقم الهاتف';
    } else if (textController.text.isEmpty) {
      errorMessage = 'من فضلك قم بكتابة وصف الطلب ';
    }

    if (errorMessage != null) {
      Get.snackbar('خطأ', errorMessage,
          duration: Duration(seconds: 10), snackPosition: SnackPosition.BOTTOM);
    } else {
      _isLoading.value = true;
      final userData = _getUserData(NoParams());
      (await _addOrder(AddOrderParams(
              token: userData!.token,
              text: textController.text,
              phone: phoneController.text)))
          .fold(_handleFailure, (r) {
        if (r) {
          _isLoading.value = false;
          phoneController.clear();
          textController.clear();
          Get.defaultDialog(
            title: 'مبارك!',
            middleText: 'تم بنجاح رفع الطلب.',
            textCancel: 'حسناً',
            onCancel: Get.back,
          );
        } else {
          _handleFailure(UnknownFailure());
        }
      });
    }
  }

  @override
  void onClose() {
    super.onClose();
    phoneController.dispose();
    textController.dispose();
  }

  void _handleFailure(Failure failure) {
    if (isLoading) _isLoading.value = false;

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
