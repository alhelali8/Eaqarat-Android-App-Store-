import 'package:eaqarat/app/modules/property_view/controllers/property_view_controller.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad_image.dart';
import 'package:eaqarat/domain/use_case/ad/edit_ad.dart';
import 'package:eaqarat/domain/use_case/ad/get_ad_details.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/property_edit/controllers/property_edit_controller.dart';

class PropertyEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PropertyEditController>(
          () => PropertyEditController(),
    );
    Get.lazyPut<PropertyViewController>(
          () => PropertyViewController(),
    );

    Get.lazyPut<AdRemoteDataSource>(
          () => AdRemoteDataSourceImp(Get.find()),
    );

    Get.lazyPut<AdRepository>(
          () => AdRepositoryImp(Get.find()),
    );

    Get.lazyPut(
          () => GetAdDetails(Get.find()),
    );
    Get.lazyPut(
          () => DeleteAdImage(Get.find()),
    );
    Get.lazyPut(
          () => EditAd(Get.find()),
    );
  }
}
