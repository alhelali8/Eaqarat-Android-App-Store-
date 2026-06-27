import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrders();

  Future<bool> addOrder(Map<String, dynamic> data, String token);
}

class OrderRemoteDataSourceImp extends OrderRemoteDataSource {
  final Request _request;

  OrderRemoteDataSourceImp(this._request);

  @override
  Future<List<OrderModel>> getOrders() async {
    final result = await _request(
        path: 'requests', method: RequestMethod.GET);
    return (result['data'] as List).map((e) => OrderModel.fromMap(e)).toList();
  }

  @override
  Future<bool> addOrder(Map<String, dynamic> data, String token) async {
    final result = await _request(
        path: 'requests', method: RequestMethod.POST, data: data, token: token);

    return result['message'] == 'submitted';
  }
}
