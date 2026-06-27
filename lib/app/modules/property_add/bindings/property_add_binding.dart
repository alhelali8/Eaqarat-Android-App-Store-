import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/property_add/controllers/property_add_controller.dart';

class PropertyAddBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceAddController>(
      () => ServiceAddController(),
    );
    Get.lazyPut<AdRemoteDataSource>(
      () => AdRemoteDataSourceImp(Get.find()),
    );

    Get.lazyPut<AdRepository>(
      () => AdRepositoryImp(Get.find()),
    );
    Get.lazyPut(() => AddAd(Get.find()));
  }
}
