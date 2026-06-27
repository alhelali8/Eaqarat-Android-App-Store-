import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:get/get.dart';

import '../controllers/forget_password_controller.dart';

class ForgetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgetPasswordController>(
      () => ForgetPasswordController(),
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
  }
}
