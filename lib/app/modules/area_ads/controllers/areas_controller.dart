import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/data/model/category_model.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/get_area_ads.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AreaAdsController extends GetxController {
  final _getAreaAds = Get.find<GetAreaAds>();
  final _getUserDataLocally = Get.find<GetUserDataLocally>();
  final _addAdToFavorite = Get.find<AddAdToFavorite>();
  final _removeAdFromFavorite = Get.find<RemoveAdFromFavorite>();

  final CategoryModel area;

  final _isLoading = Rx(true);
  final _ads = RxList<Ad>();

  bool get isLoading => _isLoading.value;

  List<Ad> get ads => _ads;

  AreaAdsController(this.area);

  UserData? _userData;

  @override
  void onInit() {
    _userData = _getUserDataLocally(NoParams());
    getAds();
    super.onInit();
  }

  void getAds() async {
    if (!isLoading) _isLoading.value = true;

    (await _getAreaAds(area.id)).fold(_handleFailure, _ads);

    if (isLoading) _isLoading.value = false;
  }

  void toggleFavorite(Ad ad) {
    if (_userData != null) {
      if (ad.isFavourite) {
        _removeAdFromFavorite(
            RemoveAdFromFavoriteParams(_userData!.token, ad.id));
      } else {
        _addAdToFavorite(AddAdToFavoriteParams(_userData!.token, ad.id));
      }
      ad.isFavourite = !ad.isFavourite;
      _ads.refresh();
    }else{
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
