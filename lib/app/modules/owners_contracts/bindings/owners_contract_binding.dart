import 'package:eaqarat/app/modules/owners_contracts/controller/owners_contract_controller.dart';
import 'package:eaqarat/domain/use_case/home/get_contract.dart';
import 'package:eaqarat/domain/use_case/home/get_my_contract_with_app.dart';
import 'package:eaqarat/domain/use_case/home/get_owners_contracts.dart';
import 'package:get/get.dart';

class OwnersContracts extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OwnersContractsController());

    Get.lazyPut(() => GetOwnersContracts(Get.find()));
    Get.lazyPut(() => GetMyContractWithApp(Get.find()));
    Get.lazyPut(() => GetContract(Get.find()));
  }
}
