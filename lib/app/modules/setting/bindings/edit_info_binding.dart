import 'package:eaqarat/app/modules/setting/controllers/edit_info_controller.dart';
import 'package:eaqarat/domain/use_case/account/edit_account.dart';
import 'package:eaqarat/domain/use_case/account/get_app_info.dart';
import 'package:get/get.dart';

class EditInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditInfoController>(
      () => EditInfoController(),
    );
    Get.lazyPut<GetAppInfo>(
      () => GetAppInfo(Get.find()),
    );

    Get.lazyPut<EditAccount>(
      () => EditAccount(Get.find()),
    );
  }
}
