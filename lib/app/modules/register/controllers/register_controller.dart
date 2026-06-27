import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/area.dart';
import 'package:eaqarat/domain/use_case/auth/get_areas.dart';
import 'package:eaqarat/domain/use_case/auth/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final _getAreas = Get.find<GetAreas>();
  final _register = Get.find<Register>();

  final _isLoading = Rx(true);

  final _areas = RxList<Area>();

  final _isNameValid = Rx(true);
  final _isEmailValid = Rx(true);
  final _isPhoneValid = Rx(true);
  final _isPasswordValid = Rx(true);
  final _isAreaValid = Rx(true);
  final _isFacilityValid = Rx(true);
  final _isRealEstateAdvertiserNumberValid = Rx(true);
  final _area = Rxn<int>();

  bool get isLoading => _isLoading.value;

  bool get isNameValid => _isNameValid.value;

  bool get isEmailValid => _isEmailValid.value;

  bool get isPhoneValid => _isPhoneValid.value;

  bool get isPasswordValid => _isPasswordValid.value;

  bool get isAreaValid => _isAreaValid.value;

  bool get isRealEstateAdvertiserNumberValid =>
      _isRealEstateAdvertiserNumberValid.value;

  bool get isFacilityValid => _isFacilityValid.value;

  List<Area> get areas => _areas;

  int? get area => _area.value;

  int? userType;

  String? name,
      email,
      phone,
      password,
      realEstateAdvertiserNumber,
      facilityName;

  @override
  void onInit() {
    super.onInit();
    getAreas();
  }

  void getAreas() async {
    if (!isLoading) _isLoading.value = true;
    (await _getAreas(NoParams())).fold(_handleFailure, _areas);
    _isLoading.value = false;
  }

  void register() async {
    final realEstateAdvertiserNumberParsed =
        int.tryParse(realEstateAdvertiserNumber ?? '') ?? 0;

    if (area == null) {
      _handleFailure(CustomFailure('من فضلك اختار منطقة'));
      return;
    }
    if (userType == null) {
      _handleFailure(CustomFailure('من فضلك اختار نوع الحساب'));
      return;
    }

    _isNameValid.value = name != null && name!.length > 3;

    _isPasswordValid.value = password != null && password!.length > 7;

    _isPhoneValid.value = phone != null && phone!.isPhoneNumber;

    _isEmailValid.value = email != null && email!.isEmail;

    _isFacilityValid.value =
        userType == 0 || (facilityName != null && facilityName!.length > 4);

    _isRealEstateAdvertiserNumberValid.value =
        userType == 0 || realEstateAdvertiserNumberParsed != 0;


    if (isNameValid &&
        isPasswordValid &&
        isPhoneValid &&
        isEmailValid &&
        area != null &&
        (userType == 0 ||
            (userType! > 0 &&
                facilityName != null &&
                realEstateAdvertiserNumberParsed > 0))) {
      _isLoading.value = true;
      (await _register(RegisterParams(
              name: name!,
              phone: phone!,
              areaId: area!,
              email: email!,
              password: password!,
              type: userType == 0
                  ? 'user'
                  : userType == 1
                      ? 'owner'
                      : 'marketed',
              facilityName: facilityName,
              realEstateAdvertiserNumber: realEstateAdvertiserNumberParsed)))
          .fold(_handleFailure, (r) {

        Get.toNamed(Routes.OTP,
            arguments: {'phone': phone, 'forgetPassword': false});
      });
    }
    _isLoading.value = false;
  }

  void changeArea(int value) {
    _area.value = value;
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
