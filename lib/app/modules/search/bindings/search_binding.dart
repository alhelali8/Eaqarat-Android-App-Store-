import 'package:eaqarat/app/modules/search/controllers/search_controller.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';
import 'package:eaqarat/domain/use_case/home/search.dart';
import 'package:get/get.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchController>(
      () => SearchController(),
    );
    Get.lazyPut(() => Search(Get.find()));

    Get.lazyPut<AdRemoteDataSource>(
            () => AdRemoteDataSourceImp(Get.find()));

    Get.lazyPut<AdRepository>(() => AdRepositoryImp(Get.find()));

    Get.lazyPut(() => AddAdToFavorite(Get.find()));
    Get.lazyPut(() => RemoveAdFromFavorite(Get.find()));
  }
}
