import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';
import 'package:eaqarat/domain/use_case/account/verify_account.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/re_share_ad.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/delete_user_order.dart';
import 'package:eaqarat/domain/use_case/home/get_user_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountController extends GetxController {
  final _getAccount = Get.find<GetAccount>();
  final _getOrders = Get.find<GetUserOrders>();
  final _deleteOrder = Get.find<DeleteUserOrder>();
  final _reShareAd = Get.find<ReShareAd>();

  final _getUserData = Get.find<GetUserDataLocally>();
  final _deleteAd = Get.find<DeleteAd>();

  final _isLoading = Rx(false);
  final _orders = RxList<Order>();

  final _account = Rxn<Account>();
  final _currentTab = Rx(0);

  UserData? userData;

  bool get isLoading => _isLoading.value;

  Account? get account => _account.value;

  bool get isAccountOwner => account?.id == userData?.id;

  int get currentTab => _currentTab.value;

  List<Order> get orders => _orders;

  bool isLoggedIn = false;

  @override
  void onInit() {
    super.onInit();
    getAccount();
  }

  void getAccount() async {
    userData = _getUserData(NoParams());

    if (userData != null) {
      isLoggedIn = true;
      if (!isLoading) _isLoading.value = true;
      (await _getAccount(GetAccountParams(
        token: userData!.token,
        accountId: null,
      )))
          .fold(_handleFailure, (v) {
        _account.value = v;
      });
      (await _getOrders(userData!.token)).fold(_handleFailure, _orders);
    }
    if (isLoading) _isLoading.value = false;
  }

  void deleteAd(int id) async {
    if (userData != null) {
      (await _deleteAd(DeleteAdParams(userData!.token, id)))
          .fold(_handleFailure, (r) {
        if (r) {
          _account.value?.ads.removeWhere((e) => e.id == id);
          _account.value?.featuredAds.removeWhere((e) => e.id == id);
          _account.refresh();
          Get.snackbar('تم بنجاح', '.تم بنجاح حذف الاعلان',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        } else {
          Get.snackbar('فشل', 'لم يتم حذف الاعلان من فضلك حاول مرة أخري.',
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.BOTTOM);
        }
      });
    }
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
              colorText: Colors.white,
              backgroundColor: Colors.red,
              snackPosition: SnackPosition.TOP);
        }
      });
    }
  }

  void reShareAd(int adId) async {
    if (userData != null) {
      (await _reShareAd(ReShareAdParams(userData!.token, adId)))
          .fold(_handleFailure, (r) {
        if (r) {
          _account.value?.ads.firstWhereOrNull((e) => e.id == adId)?.status = 1;
          _account.value?.featuredAds
              .firstWhereOrNull((e) => e.id == adId)
              ?.status = 1;
          _account.refresh();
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

  void changeCurrentTab(int index) {
    _currentTab.value = index;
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
