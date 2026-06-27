import 'package:eaqarat/app/modules/area_ads/controllers/areas_controller.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/get_area_ads.dart';
import 'package:get/get.dart';

class AreaAdsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AreaAdsController(Get.arguments));
    Get.lazyPut(() => GetAreaAds(Get.find()));

    Get.lazyPut<AuthLocalDataSource>(() => AuthLocalDataSourceImp());
    Get.lazyPut<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImp(Get.find()));
    Get.lazyPut<AuthRepository>(
        () => AuthRepositoryImp(Get.find(), Get.find()));
    Get.lazyPut(() => GetUserDataLocally(Get.find()));

    Get.lazyPut<AdRemoteDataSource>(() => AdRemoteDataSourceImp(Get.find()));

    Get.lazyPut<AdRepository>(() => AdRepositoryImp(Get.find()));

    Get.lazyPut(() => AddAdToFavorite(Get.find()));
    Get.lazyPut(() => RemoveAdFromFavorite(Get.find()));
  }
}
