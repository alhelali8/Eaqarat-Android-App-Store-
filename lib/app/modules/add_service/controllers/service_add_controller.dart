import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad.dart';
import 'package:eaqarat/domain/use_case/ad/add_service.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ServiceAddController extends GetxController {
  final _addService = Get.find<AddService>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(false);
  final _images = RxList<String>();
  final _latLng = Rxn<LatLng>();
  final _isPriceEnable = Rx(true);

  int? serviceId, officeNumber;

  bool isCarEntranceExist = false,
      isDriverRoomExist = false,
      isMaidRoomExist = false,
      isSwimmingPoolExist = false,
      isFurnished = false,
      isKitchenExist = false,
      isAppendixExist = false,
      isInnerStaircaseExist = false;

  String? officeName, officeReach, desc;

  final priceController = TextEditingController();

  final priceReductionController = TextEditingController();

  List<String> get images => _images;

  bool get isPriceEnable => _isPriceEnable.value;

  bool get isLoading => _isLoading.value;

  LatLng? get latLng => _latLng.value;

  void sendAd() async {
    String? errorMessage;

    final priceParsed = int.tryParse(priceController.text) ?? 0;
    final priceReductionParsed =
        int.tryParse(priceReductionController.text) ?? 0;
    if (priceParsed == 0 && priceReductionParsed == 0) {
      errorMessage = 'من فضلك أكتب السعر';
    } else if (images.isEmpty) {
      errorMessage = 'من فضلك اختار صورة واحدة علي الاقل';
    } else if (officeName == null) {
      errorMessage = 'من فضلك أكتب اسم المكتب';
    } else if (officeNumber == null) {
      errorMessage = 'من فضلك أكتب رقم المكتب';
    } else if (officeReach == null) {
      errorMessage = 'من فضلك أكتب رقم التواصل';
    } else if (desc == null) {
      errorMessage = 'من فضلك أكتب وسف العقار';
    } else if (serviceId == null) {
      errorMessage = 'من فضلك قم باختيار نوع الخدمة';
    } else if (latLng == null) {
      errorMessage = 'من فضلك قم باختيار الموقع';
    }

    if (errorMessage != null) {
      _handleFailure(CustomFailure(errorMessage));
    } else {
      _isLoading.value = true;
      (await _addService(
        AddServiceParams(
            token: _getUserData(NoParams())!.token,
            price: priceParsed > 0 ? priceParsed : priceReductionParsed,
            isFixedPrice: priceParsed > 0,
            images: images,
            isSwimmingPoolExist: isSwimmingPoolExist,
            officeReach: officeReach!,
            officeNumber: officeNumber!,
            officeName: officeName!,
            isKitchenExist: isKitchenExist,
            isMaidRoomExist: isMaidRoomExist,
            isInnerStaircaseExist: isInnerStaircaseExist,
            isFurnished: isFurnished,
            isDriverRoomExist: isDriverRoomExist,
            isCarEntranceExist: isCarEntranceExist,
            isAppendixExist: isAppendixExist,
            desc: desc!,
            serviceId: serviceId!,
            late: latLng!.latitude,
            long: latLng!.longitude),
      ))
          .fold(_handleFailure, (r) {
        _isLoading.value = false;
        if (r) {
          Get.defaultDialog(
              title: 'تم بنجاح',
              middleText: 'مبارك تم بنجاح رفع الاعلان',
              onConfirm: () {
                Get.back();
              },
              confirmTextColor: Colors.white,
              textConfirm: 'حسناً');
        }
      });
    }
  }

  void setIsPriceEnable(bool value) => _isPriceEnable.value = value;

  void addImages(List<String> images) {
    _images.addAll(images);
  }

  void removeImage(int index) {
    _images.removeAt(index);
  }

  void setLatLng(LatLng value) => _latLng.value = value;

  @override
  void onClose() {
    super.onClose();
    priceController.dispose();
    priceReductionController.dispose();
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
