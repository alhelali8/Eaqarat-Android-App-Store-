import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/ad_details.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad_image.dart';
import 'package:eaqarat/domain/use_case/ad/edit_ad.dart';
import 'package:eaqarat/domain/use_case/ad/get_ad_details.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PropertyEditController extends GetxController {
  final int adId = Get.arguments;

  final _getUserData = Get.find<GetUserDataLocally>();
  final _getAdDetails = Get.find<GetAdDetails>();
  final _deleteAdImage = Get.find<DeleteAdImage>();
  final _editAd = Get.find<EditAd>();

  final _isLoading = Rx(true);
  final _adDetails = Rxn<AdDetails>();
  final _images = RxList<String>();
  final _isPriceEnable = Rx(true);

  final List<int> _deletedImageIds = [];

  final priceController = TextEditingController();
  final priceReductionController = TextEditingController();

  bool get isLoading => _isLoading.value;

  AdDetails? get adDetails => _adDetails.value;

  List<String> get images => _images;

  bool get isPriceEnable => _isPriceEnable.value;

  int? propertyType;

  UserData? _userData = null;

  bool? isCarEntranceExist,
      isDriverRoomExist,
      isMaidRoomExist,
      isSwimmingPoolExist,
      isFurnished,
      isKitchenExist,
      isAppendixExist,
      isInnerStaircaseExist;

  @override
  void onInit() {
    super.onInit();
    getAdDetails();
  }

  @override
  void onClose() {
    super.onClose();
    priceController.dispose();
    priceReductionController.dispose();
  }

  void setIsPriceEnable(bool value) => _isPriceEnable.value = value;

  void getAdDetails() async {
    if (!isLoading) _isLoading.value = true;
    _userData = _getUserData(NoParams());

    if (_userData != null) {
      (await _getAdDetails(adId)).fold(_handleFailure, (v) {
        if (v.isFixedPrice) {
          priceController.text = v.price.toString();
        } else {
          priceReductionController.text = v.price.toString();
          _isPriceEnable.value = false;
        }
        _adDetails.value = v;
      });
    } else {
      Get.defaultDialog(
        title: 'خطأ',
        middleText: 'سجل دخول أولاً',
        onCancel: () => Get.toNamed(Routes.LOGIN),
        textCancel: 'حسناً',
      );
    }
    _isLoading.value = false;
  }

  void addNewImages(List<String> images) {
    _images.addAll(images);
  }

  void removeNewImage(String image) {
    _images.remove(image);
  }

  void remoteOldImage(int image) {
    _deletedImageIds.add(image);
    _adDetails.value!.images.removeWhere((key, value) => key == image);
    _adDetails.refresh();
  }

  void showConfirmDialog() {
    if (images.isEmpty && adDetails!.images.isEmpty) {
      _handleFailure(CustomFailure('من فضلك قم باختيار صورة واحدة علي الاقل'));
    } else {
      Get.defaultDialog(
          title: 'تأكيد!',
          middleText:
              'متأكد من أنك تريد تعديل الاعلان ؟${_deletedImageIds.isNotEmpty ? ' الصور التي حذفتها سيتم حذفها نهائيا. ' : ''}',
          textCancel: 'الغاء',
          textConfirm: 'متأكد',
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
            editAd();
          });
    }
  }

  void editAd() async {
    (await _editAd(EditAdParams(
            adId: adDetails!.id,
            token: _userData!.token,
            price: priceController.text.isNotEmpty
                ? int.tryParse(priceController.text) ?? adDetails!.price
                : adDetails!.price,
            priceReduction: priceReductionController.text.isNotEmpty
                ? int.tryParse(priceReductionController.text) ?? 0
                : 0,
            isSwimmingPoolExist:
                isSwimmingPoolExist ?? adDetails!.swimmingPool == 1,
            isKitchenExist: isKitchenExist ?? adDetails!.kitchen == 1,
            isMaidRoomExist: isMaidRoomExist ?? adDetails!.maidRoom == 1,
            isInnerStaircaseExist:
                isInnerStaircaseExist ?? adDetails!.innerStaircase == 1,
            isFurnished: isFurnished ?? adDetails!.furnished == 1,
            isDriverRoomExist: isDriverRoomExist ?? adDetails!.driverRoom == 1,
            isCarEntranceExist:
                isCarEntranceExist ?? adDetails!.carEntrance == 1,
            isAppendixExist: isAppendixExist ?? adDetails!.appendix == 1,
            images: images)))
        .fold(_handleFailure, (r) async {
      if (r) {
        bool isAllImagesDeleted = true;
        for (final image in _deletedImageIds) {
          (await _deleteAdImage(DeleteAdImageParams(
                  token: _userData!.token,
                  adId: adDetails!.id,
                  imageId: image)))
              .fold((e) {
            isAllImagesDeleted = false;
            _handleFailure(e);
          }, (isImageDeleted) {
            if (!isImageDeleted) isAllImagesDeleted = false;
          });
        }
        Get.defaultDialog(
          title: 'تم بنجاح!',
          textConfirm: 'حسناً',
          onConfirm: Get.back,
          confirmTextColor: Colors.white,
          middleText:
              '\n ${_deletedImageIds.isNotEmpty ? !isAllImagesDeleted ? 'لكن لم يتم حذف كل الصور' : 'وتم حذف جميع الصور التي حذفتها' : ''} تم بنجاخ تعديل الاعلان',
        );
      } else {
        _handleFailure(CustomFailure('لم يتم تعديل الاعلان.'));
      }
    });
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
