import 'package:dartz/dartz.dart' as z;
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';
import 'package:eaqarat/domain/entity/order.dart';

class GetUserOrders extends UseCase<List<Order>, String> {
  final HomeRepository _repository;

  GetUserOrders(this._repository);

  @override
  Future<z.Either<Failure, List<Order>>> call(String params) {
    return _repository.getUserOrders(params);
  }
}
