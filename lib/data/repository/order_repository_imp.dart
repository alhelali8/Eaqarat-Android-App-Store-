import 'package:dartz/dartz.dart' as z;
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/order_remote_data_source.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/repository/order_repository.dart';
import 'package:eaqarat/domain/use_case/order/add_order.dart';

class OrderRepositoryImp implements OrderRepository {
  final OrderRemoteDataSource _remoteDataSource;

  OrderRepositoryImp(this._remoteDataSource);

  @override
  Future<z.Either<Failure, List<Order>>> getOrders() async {
    try {
      final result = await _remoteDataSource.getOrders();

      return z.Right(result.map((e) => Order.fromModel(e)).toList());
    } catch (e) {

      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, bool>> addOrder(AddOrderParams params) async {
    try {
      final result =
          await _remoteDataSource.addOrder(params.toJson(), params.token);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }
}
