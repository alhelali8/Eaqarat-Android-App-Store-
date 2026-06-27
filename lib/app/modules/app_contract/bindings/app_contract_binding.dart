import 'package:eaqarat/app/modules/app_contract/controller/app_contract_controller.dart';
import 'package:eaqarat/domain/use_case/home/get_my_contract_with_app.dart';
import 'package:eaqarat/domain/use_case/home/get_owners_contracts.dart';
import 'package:get/get.dart';

class AppContractBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AppContractController());

    Get.lazyPut(() => GetOwnersContracts(Get.find()));
    Get.lazyPut(() => GetMyContractWithApp(Get.find()));
  }
}
