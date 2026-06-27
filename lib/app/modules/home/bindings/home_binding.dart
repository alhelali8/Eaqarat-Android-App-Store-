import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/account_remote_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/data_source/remote/home_remote_data_source.dart';
import 'package:eaqarat/data/repository/account_repository_imp.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/data/repository/home_repository_imp.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';
import 'package:eaqarat/domain/use_case/account/verify_account.dart';
import 'package:eaqarat/domain/use_case/auth/get_areas.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/follow_marketer.dart';
import 'package:eaqarat/domain/use_case/home/get_area_ads.dart';
import 'package:eaqarat/domain/use_case/home/get_area_details.dart';
import 'package:eaqarat/domain/use_case/home/get_areas_by_city.dart';
import 'package:eaqarat/domain/use_case/home/get_cities.dart';
import 'package:eaqarat/domain/use_case/home/get_follow_marketers.dart';
import 'package:eaqarat/domain/use_case/home/get_map_ad_brief.dart';
import 'package:eaqarat/domain/use_case/home/get_map_ads.dart';
import 'package:eaqarat/domain/use_case/home/get_marketers.dart';
import 'package:eaqarat/domain/use_case/home/get_services.dart';
import 'package:eaqarat/domain/use_case/home/get_types.dart';
import 'package:eaqarat/domain/use_case/home/rating_area.dart';
import 'package:eaqarat/domain/use_case/home/un_follow_marketer.dart';
import 'package:get/get.dart';

import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );

    Get.lazyPut(() => Request());
    Get.lazyPut<AuthLocalDataSource>(() => AuthLocalDataSourceImp());
    Get.lazyPut<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImp(Get.find()));
    Get.lazyPut<AuthRepository>(
        () => AuthRepositoryImp(Get.find(), Get.find()));
    Get.lazyPut(() => GetUserDataLocally(Get.find()));

    Get.lazyPut<HomeRemoteDataSource>(
        () => HomeRemoteDataSourceImp(Get.find()));
    Get.lazyPut<HomeRepository>(() => HomeRepositoryImp(Get.find()));
    Get.lazyPut(() => GetMapAdBrief(Get.find()));
    Get.lazyPut(() => GetTypes(Get.find()));
    Get.lazyPut(() => GetMapAds(Get.find()));

    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<AuthLocalDataSource>(
      () => AuthLocalDataSourceImp(),
    );

    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImp(Get.find(), Get.find()),
    );

    Get.lazyPut(
      () => GetAreas(Get.find()),
    );
    Get.lazyPut(
      () => GetAreaDetails(Get.find()),
    );
    Get.lazyPut(
      () => GetMapAdBrief(Get.find()),
    );

    Get.lazyPut(
      () => GetMarketers(Get.find()),
    );

    Get.lazyPut(
      () => GetFollowMarketers(Get.find()),
    );

    Get.lazyPut(
      () => FollowMarketer(Get.find()),
    );

    Get.lazyPut(
      () => UnFollowMarketer(Get.find()),
    );
    Get.lazyPut(
      () => RatingArea(Get.find()),
    );
    Get.lazyPut(
      () => GetServices(Get.find()),
    );
    Get.lazyPut(
      () => GetCities(Get.find()),
    );
    Get.lazyPut(
      () => GetAreasByCity(Get.find()),
    );
    Get.lazyPut(
      () => GetAreaAds(Get.find()),
    );
    Get.lazyPut<AccountRemoteDataSource>(
      () => AccountRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<AccountRepository>(
      () => AccountRepositoryImp(Get.find()),
    );

    Get.lazyPut(
      () => VerifyAccount(Get.find()),
    );
    Get.lazyPut(() => SetUserDataLocally(Get.find()));
  }
}
