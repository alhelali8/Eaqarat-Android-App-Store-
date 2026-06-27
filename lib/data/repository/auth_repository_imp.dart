import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/local/auth_remote_local_data_source.dart';
import 'package:eaqarat/data/data_source/remote/auth_remote_data_source.dart';
import 'package:eaqarat/domain/entity/area.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';
import 'package:eaqarat/domain/use_case/auth/login.dart';
import 'package:eaqarat/domain/use_case/auth/phone_verification.dart';
import 'package:eaqarat/domain/use_case/auth/register.dart';

class AuthRepositoryImp implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;

  AuthRepositoryImp(this._authRemoteDataSource, this._authLocalDataSource);

  @override
  Future<Either<Failure, bool>> register(RegisterParams params) async {
    try {
      final result = await _authRemoteDataSource.register(params.toJson());

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, UserData>> login(LoginParams params) async {
    try {
      final result = await _authRemoteDataSource.login(params.toJson());
      return Right(UserData.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, UserData>> phoneVerification(
      PhoneVerificationParams params) async {
    try {
      final result =
          await _authRemoteDataSource.phoneVerification(params.toJson());
      return Right(UserData.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> reSendVerificationCode(
      String phoneNumber) async {
    try {
      final result =
          await _authRemoteDataSource.reSendVerificationCode(phoneNumber);
      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Area>>> getAreas() async {
    try {
      final result = await _authRemoteDataSource.getAreas();
      return Right(result.map((e) => Area.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<void> setUserDataLocally(UserData? userData) {
    return _authLocalDataSource.setUserData(userData);
  }

  @override
  UserData? getUserDataLocally() {
    final result = _authLocalDataSource.getUserData();
    return result == null ? null : UserData.fromModel(result);
  }

  @override
  bool isLoginSkipped() {
    return _authLocalDataSource.isLoginSkipped();
  }

  @override
  Future<void> setLoginSkipped(bool status) {
    return _authLocalDataSource.setLoginSkipped(status);
  }

  @override
  Future<Either<Failure, bool>> resetPassword(
      String phone, String newPassword) async {
    try {
      final result =
          await _authRemoteDataSource.resetPassword(phone, newPassword);
      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }
}
