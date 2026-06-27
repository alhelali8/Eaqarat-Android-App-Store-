import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/auth/login.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:eaqarat/domain/use_case/auth/set_login_skipped.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/login/controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(),
    );
    Get.lazyPut(
      () => Request(),
    );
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
      () => ReSendVerificationCode(Get.find()),
    );
    Get.lazyPut(
          () => Login(Get.find()),
    );
    Get.lazyPut(
      () => SetUserDataLocally(Get.find()),
    );
    Get.lazyPut(
          () => SetUserDataLocally(Get.find()),
    );
    Get.lazyPut(
          () => SetLoginSkipped(Get.find()),
    );
  }
}
