import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetContract extends UseCase<String, GetContractParams> {
  final HomeRepository _repository;

  GetContract(this._repository);

  @override
  Future<Either<Failure, String>> call(GetContractParams params) {
    return _repository.getContract(params.token, params.contractId);
  }
}

class GetContractParams {
  final String token;
  final int contractId;

  GetContractParams(this.token, this.contractId);
}
