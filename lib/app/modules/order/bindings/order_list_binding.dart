import 'package:eaqarat/app/modules/order/controllers/add_order_controller.dart';
import 'package:eaqarat/data/data_source/remote/order_remote_data_source.dart';
import 'package:eaqarat/data/repository/order_repository_imp.dart';
import 'package:eaqarat/domain/repository/order_repository.dart';
import 'package:eaqarat/domain/use_case/order/add_order.dart';
import 'package:get/get.dart';

class AddOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AddOrderController(),
    );
    Get.lazyPut<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<OrderRepository>(
      () => OrderRepositoryImp(Get.find()),
    );
    Get.lazyPut(
      () => AddOrder(Get.find()),
    );
  }
}
