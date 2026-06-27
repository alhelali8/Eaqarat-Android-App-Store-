import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/modules/property_add/views/property_add_view.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ServiceAddController extends GetxController {

  final _addAd = Get.find<AddAd>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(false);
  final _images = RxList<String>();
  final _latLng = Rxn<LatLng>();
  final _isPriceEnable = Rx(true);

  bool isAcceptBank = true, administration = true;
  int? propertyType, area, marketedId;

  bool isCarEntranceExist = false,
      isDriverRoomExist = false,
      isMaidRoomExist = false,
      isSwimmingPoolExist = false,
      isFurnished = false,
      isKitchenExist = false,
      isAppendixExist = false,
      isInnerStaircaseExist = false;

  int propertyAge = 0,
      streetWidth = 0,
      officeNumber = 0,
      size = 0,
      allSize = 0,
      rooms = 0,
      halls = 0,
      bathrooms = 0,
      apartmentCount = 0;

  String? officeName, officeReach, desc;

  String site = siteTypes.first, coverage = coverageTypes.first;

  final priceController = TextEditingController();

  final priceReductionController = TextEditingController();

  LatLng? get latLng => _latLng.value;

  List<String> get images => _images;

  bool get isPriceEnable => _isPriceEnable.value;

  bool get isLoading => _isLoading.value;

  void sendAd() async {
    String? errorMessage;

    final priceParsed = int.tryParse(priceController.text) ?? 0;
    final priceReductionParsed =
        int.tryParse(priceReductionController.text) ?? 0;
    if (priceParsed == 0 && priceReductionParsed == 0) {
      errorMessage = 'من فضلك أكتب السعر';
    } else if (propertyType == null) {
      errorMessage = 'من فضلك اختار نوع العقار';
    } else if (area == null) {
      errorMessage = 'من فضلك اختار المنطقة';
    } else if (images.isEmpty) {
      errorMessage = 'من فضلك اختار صورة واحدة علي الاقل';
    } else if (latLng == null) {
      errorMessage = 'من فضلك اختار موقع العقار علي الخريطة';
    } else if (size < 1) {
      errorMessage = 'من فضلك أكتب مساحة العقار';
    } else if (propertyAge < 1) {
      errorMessage = 'من فضلك أكتب عمر العقار';
    } else if (streetWidth < 1) {
      errorMessage = 'من فضلك أكتب عرض الشارع';
    } else if (allSize < 1) {
      errorMessage = 'من فضلك أكتب مساحة العقار كاملاً';
    } else if (officeName == null) {
      errorMessage = 'من فضلك أكتب اسم المكتب';
    } else if (officeNumber == 0) {
      errorMessage = 'من فضلك أكتب رقم المكتب';
    } else if (officeReach == null) {
      errorMessage = 'من فضلك أكتب رقم التواصل';
    } else if (desc == null) {
      errorMessage = 'من فضلك أكتب وسف العقار';
    } else if (!administration) {
      errorMessage = 'من فضلك قم باختيار تفويض الادارة بالعرض';
    }

    if (errorMessage != null) {
      _handleFailure(CustomFailure(errorMessage));
    } else {
      _isLoading.value = true;
      (await _addAd(AddAdParams(
          token: _getUserData(NoParams())!.token,
          price: priceParsed > 0 ? priceParsed : priceReductionParsed,
          isFixedPrice: priceParsed > 0,
          area: area!,
          images: images,
          isSwimmingPoolExist: isSwimmingPoolExist,
          streetWidth: streetWidth,
          size: size,
          site: site,
          rooms: rooms,
          propertyType: propertyType!,
          propertyAge: propertyAge,
          officeReach: officeReach!,
          officeNumber: officeNumber,
          officeName: officeName!,
          late: latLng!.longitude,
          long: latLng!.longitude,
          isManagementDelegation: administration,
          isKitchenExist: isKitchenExist,
          isMaidRoomExist: isMaidRoomExist,
          isInnerStaircaseExist: isInnerStaircaseExist,
          isFurnished: isFurnished,
          isDriverRoomExist: isDriverRoomExist,
          isCarEntranceExist: isCarEntranceExist,
          isAppendixExist: isAppendixExist,
          isAd: true,
          isAcceptedBank: isAcceptBank,
          halls: halls,
          desc: desc!,
          coverage: coverage,
          bathrooms: bathrooms,
          buildingSize: allSize,
          numberOfApartments: apartmentCount,
          marketedId: marketedId)))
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

  void setLatLng(LatLng latLng) => _latLng.value = latLng;

  void addImages(List<String> images) {
    _images.addAll(images);
  }

  void removeImage(int index) {
    _images.removeAt(index);
  }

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
