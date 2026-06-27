import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/contract.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetOwnersContracts extends UseCase<List<Contract>, String> {
  final HomeRepository _repository;

  GetOwnersContracts(this._repository);

  @override
  Future<Either<Failure, List<Contract>>> call(String params) {
    return _repository.getOwnersContacts(params);
  }
}
