import 'package:eaqarat/app/modules/marketer_profile/controllers/marketer_profile_controller.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/re_share_ad.dart';
import 'package:eaqarat/domain/use_case/home/delete_user_order.dart';
import 'package:eaqarat/domain/use_case/home/get_marketer_profile.dart';
import 'package:eaqarat/domain/use_case/home/get_user_orders.dart';
import 'package:get/get.dart';

class MarketerProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MarketerProfileController(Get.arguments));

    Get.lazyPut(() => GetMarketerProfile(Get.find()));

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
  }
}
