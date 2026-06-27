import 'package:dartz/dartz.dart';
import 'package:eaqarat/domain/use_case/auth/login.dart';
import 'package:eaqarat/domain/use_case/auth/phone_verification.dart';
import 'package:eaqarat/domain/use_case/auth/register.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/entity/area.dart';

abstract class AuthRepository {
  Future<Either<Failure, bool>> register(RegisterParams params);

  Future<Either<Failure, UserData>> login(LoginParams params);

  Future<Either<Failure, UserData>> phoneVerification(
      PhoneVerificationParams params);

  Future<Either<Failure, bool>> reSendVerificationCode(String phoneNumber);

  Future<Either<Failure, List<Area>>> getAreas();

  Future<void> setUserDataLocally(UserData? userData);

  UserData? getUserDataLocally();

  bool isLoginSkipped();

  Future<void> setLoginSkipped(bool status);

  Future<Either<Failure, bool>> resetPassword(String phone, String newPassword);
}
