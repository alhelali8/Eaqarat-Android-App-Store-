import 'package:eaqarat/data/data_source/remote/account_remote_data_source.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/account_repository_imp.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/re_share_ad.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/delete_user_order.dart';
import 'package:eaqarat/domain/use_case/home/get_user_orders.dart';
import 'package:get/get.dart';

import '../controllers/account_controller.dart';

class AccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountController>(
      () => AccountController(),
    );

    Get.lazyPut<AccountRemoteDataSource>(
      () => AccountRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<AccountRepository>(
      () => AccountRepositoryImp(Get.find()),
    );

    Get.lazyPut(
      () => GetAccount(Get.find()),
    );

    Get.lazyPut<AdRemoteDataSource>(
      () => AdRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<AdRepository>(
      () => AdRepositoryImp(Get.find()),
    );
    Get.lazyPut(
      () => DeleteAd(Get.find()),
    );

    Get.lazyPut(() => GetUserOrders(Get.find()));
    Get.lazyPut(() => DeleteUserOrder(Get.find()));
    Get.lazyPut(() => ReShareAd(Get.find()));
    Get.lazyPut(() => SetUserDataLocally(Get.find()));

  }
}
