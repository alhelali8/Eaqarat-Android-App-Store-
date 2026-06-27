import 'package:eaqarat/app/modules/areas/controllers/areas_controller.dart';
import 'package:eaqarat/domain/use_case/home/get_areas_by_city.dart';
import 'package:get/get.dart';

class AreasBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AreasController(Get.arguments));
    Get.lazyPut(() => GetAreasByCity(Get.find()));
  }
}
