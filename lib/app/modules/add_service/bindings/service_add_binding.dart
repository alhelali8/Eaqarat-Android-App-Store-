import 'package:eaqarat/app/modules/add_service/controllers/service_add_controller.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/data/repository/ad_repository_imp.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_service.dart';
import 'package:get/get.dart';

class ServiceAddBinding extends Bindings {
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
    Get.lazyPut(() => AddService(Get.find()));
  }
}
