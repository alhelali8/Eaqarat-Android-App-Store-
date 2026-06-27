import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';

class VerifyAccount extends UseCase<bool, VerifyAccountParams> {
  final AccountRepository _repository;

  VerifyAccount(this._repository);

  @override
  Future<Either<Failure, bool>> call(VerifyAccountParams params) {
    return _repository.verifyAccount(
        params.token, params.facilityName, params.realEstateAdvertiserNumber);
  }
}

class VerifyAccountParams {
  final String token;
  final String facilityName;
  final int realEstateAdvertiserNumber;

  const VerifyAccountParams({
    required this.token,
    required this.facilityName,
    required this.realEstateAdvertiserNumber,
  });
}
