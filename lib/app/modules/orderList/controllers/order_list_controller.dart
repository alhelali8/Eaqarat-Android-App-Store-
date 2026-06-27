import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/use_case/order/get_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderListController extends GetxController {
  final _getOrders = Get.find<GetOrders>();

  final _isLoading = Rx(true);
  final _orders = RxList<Order>();

  bool get isLoading => _isLoading.value;

  List<Order> get orders => _orders;

  @override
  void onInit() {
    super.onInit();
    getOrders();
  }

  void getOrders() async {
    if (!isLoading) _isLoading.value = true;
    (await _getOrders(NoParams())).fold(_handleFailure, _orders);
    _isLoading.value = false;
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
