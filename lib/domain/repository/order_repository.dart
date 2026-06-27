import 'package:dartz/dartz.dart' as z;
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/use_case/order/add_order.dart';

abstract class OrderRepository {
  Future<z.Either<Failure, List<Order>>> getOrders();
  Future<z.Either<Failure, bool>> addOrder(AddOrderParams params);
}
