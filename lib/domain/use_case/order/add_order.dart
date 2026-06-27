import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/order_repository.dart';

class AddOrder extends UseCase<bool, AddOrderParams> {
  final OrderRepository _repository;

  AddOrder(this._repository);

  @override
  Future<Either<Failure, bool>> call(AddOrderParams params) {
    return _repository.addOrder(params);
  }
}

class AddOrderParams {
  final String phone;
  final String text;
  final String token;

  AddOrderParams(
      {required this.phone, required this.text, required this.token});

  Map<String, dynamic> toJson() => {
        'phone': phone,
        'text': text,
      };
}
