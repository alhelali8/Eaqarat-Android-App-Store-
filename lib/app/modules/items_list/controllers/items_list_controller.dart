import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/get_bank_ads.dart';
import 'package:eaqarat/domain/use_case/ad/get_favorite_ads.dart';
import 'package:eaqarat/domain/use_case/ad/get_featured_ads.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsListController extends GetxController {
  final _type = Get.arguments as ItemsListType;
  final _getUserDataLocally = Get.find<GetUserDataLocally>();

  final _getFeaturedAds = Get.find<GetFeaturedAds>();
  final _getFavoriteAd = Get.find<GetFavoriteAds>();

  final _getBankAds = Get.find<GetBankAds>();

  final _addAdToFavorite = Get.find<AddAdToFavorite>();

  final _removeAdFromFavorite = Get.find<RemoveAdFromFavorite>();

  final _isLoading = Rx(true);
  final _isItemsLoading = Rx(false);

  final _ads = RxList<Ad>();
  final _title = Rx('');
  final _isByPrice = Rx(false);

  bool get isLoading => _isLoading.value;

  String get title => _title.value;

  List<Ad> get ads => _ads;

  UserData? _userData;

  bool isFeatured = false;
  bool isFavorite = false;

  bool get isByPrice => _isByPrice.value;

  bool get isItemsLoading => _isItemsLoading.value;

  @override
  void onInit() {
    super.onInit();
    _userData = _getUserDataLocally(NoParams());
    getAds();
  }

  void getAds() async {
    if (!isItemsLoading) _isItemsLoading.value = true;



    if (_type == ItemsListType.favorite) {
      _title.value = 'المفضلة';
      isFavorite = true;

      if (_userData != null) {
        (await _getFavoriteAd(_userData!.token)).fold(_handleFailure, _ads);
      } else {
        _handleFailure(CustomFailure('سجل دخول أولاً'));
      }
    } else if (_type == ItemsListType.bank) {
      _title.value = 'اعلانات رهن التمويل';

      (await _getBankAds(isByPrice)).fold(_handleFailure, _ads);
    } else {
      _title.value = 'الاعلانات المميزة';
      isFeatured = true;

      (await _getFeaturedAds(isByPrice)).fold(_handleFailure, _ads);
    }

    if (isLoading) _isLoading.value = false;
    if (isItemsLoading) _isItemsLoading.value = false;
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

  void togglePrice() {
    _isByPrice.value = !isByPrice;
    getAds();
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

enum ItemsListType { featured, bank, favorite, normal }
