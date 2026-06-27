import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/repository/order_repository.dart';
import 'package:dartz/dartz.dart' as z;

class GetOrders extends UseCase<List<Order>, NoParams> {
  final OrderRepository _orderRepository;

  GetOrders(this._orderRepository);

  @override
  Future<z.Either<Failure, List<Order>>> call(NoParams params) {
    return _orderRepository.getOrders();
  }
}
