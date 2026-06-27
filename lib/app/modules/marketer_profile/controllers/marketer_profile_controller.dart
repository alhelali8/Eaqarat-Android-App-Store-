import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/re_share_ad.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/delete_user_order.dart';
import 'package:eaqarat/domain/use_case/home/get_marketer_profile.dart';
import 'package:eaqarat/domain/use_case/home/get_user_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarketerProfileController extends GetxController {
  final int marketerId;

  final _getMarketerProfile = Get.find<GetMarketerProfile>();
  final _getUserData = Get.find<GetUserDataLocally>();
  final _deleteAd = Get.find<DeleteAd>();
  final _getOrders = Get.find<GetUserOrders>();
  final _deleteOrder = Get.find<DeleteUserOrder>();
  final _reShareAd = Get.find<ReShareAd>();

  final _orders = RxList<Order>();
  final _isLoading = Rx(false);
  final _marketerProfile = Rxn<Account>();
  final _currentTab = Rx(0);

  MarketerProfileController(this.marketerId);

  bool get isLoading => _isLoading.value;

  Account? get marketerProfile => _marketerProfile.value;

  bool get isAccountOwner => userData?.id == marketerId;

  int get currentTab => _currentTab.value;

  List<Order> get orders => _orders;

  UserData? userData;

  @override
  void onInit() {
    super.onInit();
    userData = _getUserData(NoParams());
    getMarketerProfile();
    if (isAccountOwner) {
      getOrders();
    }
  }

  void getOrders() async {
    (await _getOrders(userData!.token)).fold(_handleFailure, _orders);
  }

  void getMarketerProfile() async {
    if (!isLoading) _isLoading.value = true;

    (await _getMarketerProfile(marketerId))
        .fold(_handleFailure, _marketerProfile);

    if (isLoading) _isLoading.value = false;
  }

  void changeCurrentTab(int index) {
    _currentTab.value = index;
  }

  void deleteOrder(int id) async {
    if (userData != null) {
      (await _deleteOrder(DeleteUserOrderParams(userData!.token, id)))
          .fold(_handleFailure, (r) {
        if (r) {
          _orders.removeWhere((e) => e.id == id);
          Get.snackbar('تم بنجاح', '.تم بنجاح حذف الطلب',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        } else {
          Get.snackbar('فشل', 'لم يتم حذف الطلب من فضلك حاول مرة أخري.',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        }
      });
    }
  }

  void deleteAd(int id) async {
    if (userData != null) {
      (await _deleteAd(DeleteAdParams(userData!.token, id)))
          .fold(_handleFailure, (r) {
        if (r)
          Get.snackbar('تم بنجاح', '.تم بنجاح حذف الاعلان',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        else {
          Get.snackbar('فشل', 'لم يتم حذف الاعلان من فضلك حاول مرة أخري.',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        }
      });
    }
  }

  void reShareAd(int adId) async {
    if (userData != null) {
      (await _reShareAd(ReShareAdParams(userData!.token, adId)))
          .fold(_handleFailure, (r) {
        if (r) {
          _marketerProfile.value?.ads
              .firstWhereOrNull((e) => e.id == adId)
              ?.status = 1;
          _marketerProfile.value?.featuredAds
              .firstWhereOrNull((e) => e.id == adId)
              ?.status = 1;
          _marketerProfile.refresh();
          Get.snackbar('تم بنجاح', '.تم بنجاح اعادة نشر الاعلان',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        } else {
          Get.snackbar('فشل', 'لم يتم اعادة نشر الاعلان من فضلك حاول مرة أخري.',
              duration: Duration(seconds: 30),
              colorText: Colors.white,
              backgroundColor: Colors.red,
              snackPosition: SnackPosition.TOP);
        }
      });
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
