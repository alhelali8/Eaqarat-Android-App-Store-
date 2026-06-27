import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class ResetPassword extends UseCase<bool, ResetPasswordParams> {
  final AuthRepository _repository;

  ResetPassword(this._repository);

  @override
  Future<Either<Failure, bool>> call(ResetPasswordParams params) {
    return _repository.resetPassword(params.phone, params.newPassword);
  }
}

class ResetPasswordParams {
  final String phone;
  final String newPassword;

  ResetPasswordParams(this.phone, this.newPassword);
}
