import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/ad_details.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/get_ad_details.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';

class PropertyViewController extends GetxController {

  final int adId = Get.arguments;
  final _getAdDetails = Get.find<GetAdDetails>();
  final _addAdToFavorite = Get.find<AddAdToFavorite>();
  final _removeAdFromFavorite = Get.find<RemoveAdFromFavorite>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(true);
  final _adDetails = Rxn<AdDetails>();
  final _currentSliderIndex = Rx(0);
  final _isFavorite = Rx(false);

  bool get isLoading => _isLoading.value;

  AdDetails? get adDetails => _adDetails.value;

  int get currentSliderIndex => _currentSliderIndex.value;

  bool get isFavorite => _isFavorite.value;

  final pageController = PageController();

  UserData? _userData;

  @override
  void onInit() {
    super.onInit();
    getAdDetails();
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }

  void setCurrentSliderIndex(int index) {
    _currentSliderIndex.value = index;
  }

  void getAdDetails() async {
    _userData = _getUserData(NoParams());

    if (!isLoading) _isLoading.value = true;

    (await _getAdDetails(adId)).fold(_handleFailure, (r) {
      _isFavorite.value = r.favourite == 1;
      _adDetails.value = r;
    });

    _isLoading.value = false;
  }

  void toggleIsFavorite() async {
    if (_userData != null) {

      if (isFavorite) {
        (await _removeAdFromFavorite(
                RemoveAdFromFavoriteParams(_userData!.token, adId)))
            .fold((l) {}, (r) {
          if (r) _isFavorite.value = false;
        });
      } else {
        (await _addAdToFavorite(AddAdToFavoriteParams(_userData!.token, adId)))
            .fold((l) {}, (r) {
          if (r) _isFavorite.value = true;
        });
      }
    } else {
      Get.toNamed(Routes.LOGIN);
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
