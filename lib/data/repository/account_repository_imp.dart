import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/account_remote_data_source.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/app_info.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';
import 'package:eaqarat/domain/use_case/account/edit_account.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';

class AccountRepositoryImp implements AccountRepository {
  final AccountRemoteDataSource _accountRemoteDataSource;

  AccountRepositoryImp(this._accountRemoteDataSource);

  @override
  Future<Either<Failure, Account>> getAccount(GetAccountParams params) async {
    try {
      final result = await _accountRemoteDataSource.getAccount(
          token: params.token, accountId: params.accountId);
      return Right(Account.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, AppInfo>> getAppInfo() async {
    try {
      final result = await _accountRemoteDataSource.getAppInfo();
      return Right(AppInfo.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> editAccount(EditAccountParams params) async {
    try {
      final result = await _accountRemoteDataSource.editAccount(
          params.token, await params.toFormData());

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
  Future<Either<Failure, bool>> verifyAccount(
      String token, String facilityName, int realEstateAdvertiserNumber) async {
    try {
      final result = await _accountRemoteDataSource.verifyAccount(
          token, facilityName, realEstateAdvertiserNumber);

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
