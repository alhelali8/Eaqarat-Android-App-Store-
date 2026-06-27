import 'package:eaqarat/data/data_source/remote/order_remote_data_source.dart';
import 'package:eaqarat/data/repository/order_repository_imp.dart';
import 'package:eaqarat/domain/repository/order_repository.dart';
import 'package:eaqarat/domain/use_case/order/get_orders.dart';
import 'package:get/get.dart';

import '../controllers/order_list_controller.dart';

class OrderListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderListController>(
      () => OrderListController(),
    );
    Get.lazyPut<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImp(Get.find()),
    );
    Get.lazyPut<OrderRepository>(
      () => OrderRepositoryImp(Get.find()),
    );
    Get.lazyPut(
      () => GetOrders(Get.find()),
    );
  }
}
