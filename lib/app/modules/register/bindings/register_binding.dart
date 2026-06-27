import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/data/repository/auth_repository_imp.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/auth/get_areas.dart';
import 'package:eaqarat/domain/use_case/auth/register.dart';
import 'package:get/get.dart';

import '../controllers/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(
      () => RegisterController(),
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
      () => GetAreas(Get.find()),
    );
    Get.lazyPut(
      () => Register(Get.find()),
    );
  }
}
