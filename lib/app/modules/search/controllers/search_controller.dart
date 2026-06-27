import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  final _getUserData = Get.find<GetUserDataLocally>();
  final _search = Get.find<Search>();
  final _addAdToFavorite = Get.find<AddAdToFavorite>();
  final _removeAdFromFavorite = Get.find<RemoveAdFromFavorite>();

  final _isLoading = Rx(false);
  final _result = RxList<Ad>();

  final _isByLowPrice = Rx(true);
  final _isAcceptBank = Rx(true);

  String? site;

  int? propertyAge, rooms, halls, bathrooms;

  bool get isByLowPrice => _isByLowPrice.value;

  bool get isAcceptBank => _isAcceptBank.value;

  bool get isLoading => _isLoading.value;

  List<Ad> get result => _result;

  void changeIsByLowPrice(bool value) => _isByLowPrice.value = value;

  void changeIsAcceptBank(bool value) => _isAcceptBank.value = value;

  UserData? _userData;

  @override
  void onInit() {
    super.onInit();
    _userData = _getUserData(NoParams());
  }

  void search() async {
    _isLoading.value = true;

    ((await _search(
      SearchParams(
          isAcceptBank: isAcceptBank,
          isByLowPrice: isByLowPrice,
          bathrooms: bathrooms,
          halls: halls,
          propertyAge: propertyAge,
          rooms: rooms,
          site: site),
    ))
        .fold(_handleFailure, (r) {
      if (r.isEmpty) {
        Get.snackbar('لا يوجد نتائج', 'لا يوجد نتائج من فضلك حاول مرة أخري',
            duration: Duration(seconds: 15),
            snackPosition: SnackPosition.BOTTOM);
      } else {
        _result.value = r;
      }
    }));
    _isLoading.value = false;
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
      _result.refresh();
    }
  }

  void clearResult() {
    _result.clear();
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
