import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class DeleteUserOrder extends UseCase<bool, DeleteUserOrderParams> {
  final HomeRepository _repository;

  DeleteUserOrder(this._repository);

  @override
  Future<Either<Failure, bool>> call(params) {
    return _repository.deleteUserOrder(params.token, params.id);
  }
}

class DeleteUserOrderParams {
  final String token;
  final int id;

  DeleteUserOrderParams(this.token, this.id);
}
