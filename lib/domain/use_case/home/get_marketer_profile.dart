import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetMarketerProfile extends UseCase<Account, int> {
  final HomeRepository _repository;

  GetMarketerProfile(this._repository);

  @override
  Future<Either<Failure, Account>> call(int params) {
    return _repository.getMarketerProfile(params);
  }
}
