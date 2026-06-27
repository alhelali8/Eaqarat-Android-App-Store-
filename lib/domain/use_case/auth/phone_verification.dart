import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class PhoneVerification extends UseCase<UserData, PhoneVerificationParams> {
  final AuthRepository _authRepository;

  PhoneVerification(this._authRepository);

  @override
  Future<Either<Failure, UserData>> call(PhoneVerificationParams params) {
    return _authRepository.phoneVerification(params);
  }
}

class PhoneVerificationParams {
  final String phone;
  final String code;

  PhoneVerificationParams({required this.phone, required this.code});

  Map<String, dynamic> toJson() => {
        'phone': this.phone,
        'code': this.code,
      };
}
