import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class Login extends UseCase<UserData, LoginParams> {
  final AuthRepository _authRepository;

  Login(this._authRepository);

  @override
  Future<Either<Failure, UserData>> call(LoginParams params) {
    return _authRepository.login(params);
  }
}

class LoginParams {
  final String phoneNumber;
  final String password;

  LoginParams(this.phoneNumber, this.password);

  Map<String, dynamic> toJson() => {
        'phone': this.phoneNumber,
        'password': this.password,
      };
}
