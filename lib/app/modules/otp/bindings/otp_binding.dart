import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/auth/phone_verification.dart';
import 'package:eaqarat/domain/use_case/auth/re_send_verification_code.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/otp/controllers/otp_controller.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpController>(
      () => OtpController(),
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
      () => SetUserDataLocally(Get.find()),
    );
    Get.lazyPut(() => PhoneVerification(Get.find()));
  }
}
