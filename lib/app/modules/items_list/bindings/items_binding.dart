import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/get_bank_ads.dart';
import 'package:eaqarat/domain/use_case/ad/get_favorite_ads.dart';
import 'package:eaqarat/domain/use_case/ad/get_featured_ads.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:get/get.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';

class ItemsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemsListController>(
      () => ItemsListController(),
    );

    Get.lazyPut<AuthLocalDataSource>(() => AuthLocalDataSourceImp());
    Get.lazyPut<AuthRemoteDataSource>(
            () => AuthRemoteDataSourceImp(Get.find()));
    Get.lazyPut<AuthRepository>(
            () => AuthRepositoryImp(Get.find(), Get.find()));
    Get.lazyPut(() => GetUserDataLocally(Get.find()));

    Get.lazyPut<AdRemoteDataSource>(
            () => AdRemoteDataSourceImp(Get.find()));

    Get.lazyPut<AdRepository>(() => AdRepositoryImp(Get.find()));

    Get.lazyPut(() => GetFeaturedAds(Get.find()));
    Get.lazyPut(() => GetFavoriteAds(Get.find()));
    Get.lazyPut(() => GetBankAds(Get.find()));
    Get.lazyPut(() => AddAdToFavorite(Get.find()));
    Get.lazyPut(() => RemoveAdFromFavorite(Get.find()));

  }
}
