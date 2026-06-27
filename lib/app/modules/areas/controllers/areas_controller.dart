import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/model/category_model.dart';
import 'package:eaqarat/domain/use_case/home/get_areas_by_city.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AreasController extends GetxController {
  final _getAreasByCity = Get.find<GetAreasByCity>();

  final int cityId;

  final _isLoading = Rx(true);
  final _areas = RxList<CategoryModel>();

  bool get isLoading => _isLoading.value;

  List<CategoryModel> get areas => _areas;

  AreasController(this.cityId);

  @override
  void onInit() {
    getAreas();
    super.onInit();
  }

  void getAreas() async {
    if (!isLoading) _isLoading.value = true;
    (await _getAreasByCity(cityId)).fold(_handleFailure, _areas);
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
