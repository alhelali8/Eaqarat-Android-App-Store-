import 'package:eaqarat/data/data_source/remote/account_remote_data_source.dart';
import 'package:eaqarat/data/repository/account_repository_imp.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';
import 'package:eaqarat/domain/use_case/account/get_app_info.dart';
import 'package:get/get.dart';

import '../controllers/setting_controller.dart';

class SettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingController>(
      () => SettingController(),
    );

    Get.lazyPut<GetAppInfo>(
      () => GetAppInfo(Get.find()),
    );
    Get.lazyPut<AccountRepository>(
      () => AccountRepositoryImp(Get.find()),
    );
    Get.lazyPut<AccountRemoteDataSource>(
          () => AccountRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut(
          () => GetAccount(Get.find()),
    );
  }
}
