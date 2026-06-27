import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class ReSendVerificationCode extends UseCase<bool, String> {
  final AuthRepository _authRepository;

  ReSendVerificationCode(this._authRepository);

  @override
  Future<Either<Failure, bool>> call(String params) {
    return _authRepository.reSendVerificationCode(params);
  }
}
