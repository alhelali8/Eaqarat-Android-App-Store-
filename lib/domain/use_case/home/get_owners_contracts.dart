import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetMyContractWithApp extends UseCase<String, String> {
  final HomeRepository _repository;

  GetMyContractWithApp(this._repository);

  @override
  Future<Either<Failure, String>> call(String params) {

    return _repository.getMyContactWithApp(params);
  }
}
